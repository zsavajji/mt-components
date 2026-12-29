import QtQuick 2.0

Item {
    property int minHeight: 48
    property int openWidth: 320
    property string accentColor: '#1c94ff'

    property ListModel filtersA: ListModel {
        ListElement {name: "Gmail"}
        ListElement {name: "Hotmail"}
        ListElement {name: "Yahoo"}
        ListElement {name: "Work"}
    }
    property ListModel filtersB: ListModel {
        ListElement {name: "Inbox"}
        ListElement {name: "Sent"}
        ListElement {name: "Drafts"}
        ListElement {name: "Spam"}
    }
    property int selection: 0
    property string filterA: ""
    property string filterB: ""

    id: filter

    width: 320
    height: filter.minHeight

    onHeightChanged: parent.height = height

    state: 'default'
    states: [
        State {
            name: 'default' // closed
            PropertyChanges { target: filter; height: filter.minHeight }
            //            PropertyChanges { target: filterListA; open: false }
            //            PropertyChanges { target: filterListB; open: false }
        },
        State {
            name: 'filters' // open
            PropertyChanges { target: filter; z: 10 }
//            PropertyChanges { target: filter; height: 232 } // TODO reduce height if less than 4+ items?
            PropertyChanges { target: listBg; height: 208 }
            PropertyChanges { target: filterListA; interactive: filterListA.open }
            PropertyChanges { target: filterListB; interactive: filterListB.open }
            PropertyChanges { target: filterListB; opacity: filterListB.open ? 1 : .5 }
            PropertyChanges { target: filterListA; opacity: filterListA.open ? 1 : .5 }
            PropertyChanges { target: listBg; color: '#1c94ff' } //HARDCODED! can't use properties here
            PropertyChanges { target: dropShadow; visible: true }
        }
    ]

    transitions: [
        Transition {
            to: 'filters'
            NumberAnimation { target: listBg; property: 'height'; duration: 100 }
            NumberAnimation { target: filter; property: 'height'; duration: 100 }
        },
        Transition {
            from: 'filters'
            SequentialAnimation {
                ParallelAnimation {
                    PropertyAnimation { target: listBg; property: 'color'; duration: 100 }
                    NumberAnimation { target: listBg; property: 'height'; duration: 100 }
                    NumberAnimation { target: filter; property: 'height'; duration: 100 }
                }
                PropertyAction { target: filter; property: 'z'}
            }
        }

    ]

    function setFilters(f1, f2) {
        var i;
        userFiltersA.clear()
        userFiltersA.append({"name": f1 })
        for (i = 0; i < filtersA.count; i++) {
            if (filtersA.get(i).name != f1 )  userFiltersA.append({"name": filtersA.get(i).name })
        }
        userFiltersB.clear()
        userFiltersB.append({"name": f2 })
        for (i = 0; i < filtersB.count; i++) {
            if (filtersB.get(i).name != f2 )  userFiltersB.append({"name": filtersB.get(i).name })
        }
    }

    function chooseFilter(f, idx) {

        if (filter.state == 'default') {
            filter.state = 'filters'
            if (f == "A") {
                filterListA.open = true
            } else {
                filterListB.open = true
            }
        } else {
            filter.state = 'default'
            // reorder list
            var s;
            var i;
            if (f == "A") {
                s = userFiltersA.get(idx).name
                userFiltersA.clear()
                userFiltersA.append({"name": s })
                for (i = 0; i < filtersA.count; i++) {
                    if (filtersA.get(i).name != s )  userFiltersA.append({"name": filtersA.get(i).name })
                }
                filterA = s
            } else {
                s = userFiltersB.get(idx).name
                userFiltersB.clear()
                userFiltersB.append({"name": s })
                for (i = 0; i < filtersB.count; i++) {
                    if (filtersB.get(i).name != s )  userFiltersB.append({"name": filtersB.get(i).name })
                }
                filterB = s
            }
            //            print('filter ' + s)
        }
    }

    function buildLists() {
        for (var i = 0; i < filtersA.count; i++) {
            userFiltersA.append({"name": filtersA.get(i).name })
        }
        for (var i = 0; i < filtersB.count; i++) {
            userFiltersB.append({"name": filtersB.get(i).name })
        }
    }
    Component.onCompleted: {
        buildLists()
        filterA = userFiltersA.get(0).name
        filterB = userFiltersB.get(0).name
    }

    ListModel { id: userFiltersA }
    ListModel { id: userFiltersB }

    MouseArea { // to close
        x: -filter.x
        width: 320 //savvy.width
        height: 480 //savvy.height
        onClicked: {
            filter.state = 'default'
            filterListA.open = false
            filterListB.open = false
        }
        visible: filter.state == "filters"
    }

    Rectangle {
        id: listBg
        width: filter.width
        height: filter.minHeight //main.state == 'filters' ? main.height : main.minHeight
        color: (filterListA.pressed || filterListB.pressed) ? filter.accentColor : 'transparent' //#00ffffff'
        clip: true

        ListView {
            id: filterListA

            property bool open: false
            property bool pressed: false

            width: filterListA.open ? listBg.width : 100
            height: filterListA.open ? listBg.height : filter.minHeight

            interactive: false
            model: userFiltersA
            delegate:
                Item {
                width: parent.width
                height: 52
                Rectangle { // highlight
                    id: bgA
                    x: -parent.x
                    width: 320
                    height: parent.height
                    color: filter.state == 'filters' ? '#20000000' : "transparent" //filter.accentColor
                    visible: filterItemA.pressed
                }
                MouseArea {
                    id: filterItemA
                    width: filter.state == 'filters' ? parent.width : filterListB.x
                    height: bgA.height
                    visible: filter.state == "default" || filterListA.open
                    onPressed: filterListA.pressed = true
                    onReleased: filterListA.pressed = false
                    onClicked: {
                        chooseFilter('A', index)
                        filterListA.open = filter.state == "filters"
                    }

                }
                Text { // title
                    x: 11
                    y: 15
                    text: name
                    font.family: savvy.fonts.regular.name
                    font.pixelSize: 19
                    color: filter.state == 'filters' ? 'white' : filterItemA.pressed ? 'white' : filter.accentColor

                    Item {
                        width: 11
                        height: 7
                        anchors.left: parent.right
                        anchors.leftMargin: 5
                        y: 5
                        clip: true
                        visible: filter.selection == index && filter.state != 'filters'
                        Rectangle {
                            width: 7.5
                            height: 7.5
                            color: filter.accentColor
                            transformOrigin: Item.TopLeft
                            rotation: -45
                        }
                    }
                }
            }

            // scrollbar
            Rectangle {
                width: 2
                height: parent.visibleArea.heightRatio * parent.height
                anchors.right: parent.right
                anchors.rightMargin: 1
                y: parent.visibleArea.yPosition * parent.height
                visible: parent.interactive
                color: '#80ffffff'
            }
        }

        ListView {
            id: filterListB

            property bool open: false
            property bool pressed: false

            x: filterListB.open ? 0 : 100
            width: listBg.width
            height: filterListB.open ? listBg.height : filter.minHeight

            interactive: false
            model: userFiltersB
            delegate:
                Item {
                width: parent.width
                height: 52
                Rectangle {
                    id: bgB
                    x: -filterListB.x
                    width: 320
                    height: parent.height
                    color: filter.state == 'filters' ? '#20000000' : "transparent" //filter.accentColor
                    visible: filterItemB.pressed
                }
                MouseArea {
                    id: filterItemB
                    width: filter.state == 'filters' ? parent.width : 210
                    height: bgB.height
                    visible: filter.state == "default" || filterListB.open
                    onPressed: filterListB.pressed = true
                    onReleased: filterListB.pressed = false
                    onClicked: {
                        chooseFilter('B', index)
                        filterListB.open = filter.state == "filters"
                    }
                }
                Text { // title
                    x: filterListB.open ? 111 : 11
                    y: 15
                    text: name
                    font.family: savvy.fonts.regular.name
                    font.pixelSize: 19
                    color: filter.state == 'filters' ? 'white' : filterItemB.pressed ? 'white' : filter.accentColor

                    Item {
                        width: 11
                        height: 7
                        anchors.left: parent.right
                        anchors.leftMargin: 5
                        y: 5
                        clip: true
                        visible: filter.selection == index && filter.state != 'filters'
                        Rectangle {
                            width: 7.5
                            height: 7.5
                            color: filter.accentColor
                            transformOrigin: Item.TopLeft
                            rotation: -45
                        }
                    }
                }
            }
            // scrollbar
            Rectangle {
                width: 2
                height: parent.visibleArea.heightRatio * parent.height
                anchors.right: parent.right
                anchors.rightMargin: 1
                y: parent.visibleArea.yPosition * parent.height
                visible: parent.interactive
                color: '#80ffffff'
            }
        }

        Image {
            id: dropShadow
            width: parent.width
            anchors.bottom: parent.bottom
            source: "images/dropShadow.png"
            visible: (listBg.color == filter.accentColor) //false
        }

    }

}
