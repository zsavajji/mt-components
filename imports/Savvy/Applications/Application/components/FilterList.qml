import QtQuick 2.0
import Savvy.Style 1.0 // SavvyStyle: was the root object "savvy"

Item {

    property bool isWhite: true
    property int minHeight: 48
    property bool disable: false
    property int selectionIdx: 0
    property string selection: ''

    property ListModel filters: ListModel { }
    // ListElement {name: "Filter 1"}
    property ListModel userFilters: ListModel { }

    id: filterList

    width: 320
    height: listBg.height

    visible: filters.count > 0

    onHeightChanged: parent.height = filterList.height

    state: 'default'
    states: [
        State {
            name: 'default' // closed
            PropertyChanges { target: filterList; height: filterList.minHeight }
        },
        State {
            name: 'filters' // open
            PropertyChanges { target: filterList; z: 10 }
            PropertyChanges { target: listBg; height: Math.min(284, (filters.count*52)-2) }
            PropertyChanges { target: listBg; width: 320 }
            PropertyChanges { target: listView; visible: true }
            PropertyChanges { target: listView; interactive: true } // filters.count > 5 }
            PropertyChanges { target: accentBg; visible: true }
            PropertyChanges { target: opacityMask; visible: true }
        }
    ]

    transitions: [
        Transition {
            to: 'filters'
            SequentialAnimation {
                ScriptAction { script: listView.positionViewAtBeginning() }
                PropertyAction { target: listBg; property: 'width' }
                ParallelAnimation {
                    NumberAnimation { target: listBg; property: 'height'; duration: 100 }
                    NumberAnimation { target: filterList; property: 'height'; duration: 100 }
                }
            }
        },
        Transition {
            from: 'filters'
            SequentialAnimation {
                ParallelAnimation {
                    PropertyAnimation { target: listBg; property: 'color'; duration: 100 }
                    NumberAnimation { target: listBg; property: 'height'; duration: 100 }
                    NumberAnimation { target: filterList; property: 'height'; duration: 100 }
                }
                NumberAnimation { target: listBg; property: 'width'; duration: 5 }
                PropertyAction { target: filterList; property: 'z'}
            }
        }

    ]

    function chooseFilter(idx) {
        if (filterList.state == 'default') {
            filterList.state = 'filters'
        } else {
            filterList.state = 'default'
            filterList.selectionIdx = idx
//            var s = userFilters.get(idx).name
            selection = userFilters.get(idx).name
            // reorder list
//            userFilters.clear()
//            userFilters.append({"name": s })
//            for (var i = 0; i < filters.count; i++) {
//                if (filters.get(i).name != s )  userFilters.append({"name": filters.get(i).name })
//            }
//            print('filter ' + selection)
        }
    }

    function buildList() {
        userFilters.clear()
        if (filters.count > 0) {
            for (var i = 0; i < filters.count; i++) {
                userFilters.append({"name": filters.get(i).name })
            }
            filterList.selection = userFilters.get(selectionIdx).name
        }
    }
    onFiltersChanged: {
        buildList()
    }
    Component.onCompleted: {
        buildList()
    }

    MouseArea {
        x: -filterList.x
        width: 320 //savvy.width
        height: 480 //savvy.height
        onClicked: filterList.state = 'default'
        visible: filterList.state == "filters"
    }

    Rectangle { // opacity mask
        id: opacityMask
        width: parent.width
        height: 480-(listBg.height+20) // 20 is status height
        anchors.top: parent.bottom
        color: isWhite ? '#99ffffff' : '#99000000' // at 60%
        visible: false
    }

    Item {
        id: listBg
        width: filterList.width
        height: filterList.minHeight

        Rectangle {
            id: accentBg
            anchors.fill: parent
            color: SavvyStyle.accentColor
            visible: mouseOpen.pressed
            Image {
                id: shadow
                width: parent.width
                height: 6
                anchors.bottom: parent.bottom
                source: 'images/dropShadow.png'
            }
        }

        //        x: -filterList.x
        //    }

        Item {
            width: 224
            height: filterList.minHeight
            Text { // title
                property string theTitle: filterList.selection //''
//                Component.onCompleted: theTitle = filters.get(filterList.selectionIdx).name
                id: titleTxt
                x: 10
                y: 12
                text: theTitle
                font.family: SavvyStyle.fonts.regular.name
                font.pixelSize: 20
                color: mouseOpen.pressed ? 'white' : filterList.disable ? (isWhite ? 'black' : 'white') : SavvyStyle.accentColor
                visible: !listView.visible
                Item { // arrow head
                    width: 11
                    height: 7
                    anchors.left: parent.right
                    anchors.leftMargin: 5
                    y: 6
                    clip: true
                    visible: filters.count > 1 && !mouseOpen.pressed
                    Rectangle {
                        width: 7 //7.5
                        height: 7 //7.5
                        color: titleTxt.color
                        transformOrigin: Item.TopLeft
                        rotation: -45
                    }
                }
            }
            MouseArea {
                id: mouseOpen
                anchors.fill: parent
                onClicked: chooseFilter(0)
                visible: filters.count > 1
            }
        }

        ListView {
            id: listView
            width: listBg.width
            height: listBg.height

            clip: true
            interactive: false
            visible: false
            model: filters

            pressDelay: 50

            delegate:
                Item {
                width: parent.width
                height: index == 0 ? 50 : 52
                Rectangle {
                    id: bg
                    anchors.fill: parent
                    color: filterList.state == 'filters' ? '#20000000' : 'transparent'
                    visible: filterItemM.pressed
                }
                MouseArea {
                    id: filterItemM
                    width: filterList.state == 'filters' ? parent.width : 210
                    height: bg.height
                    onClicked: chooseFilter(index)
                    visible: filters.count > 1
                }
                Text { // title
                    x: 10
                    y: 15
                    text: name
                    font.family: SavvyStyle.fonts.regular.name
                    font.bold: filterList.selectionIdx == index
                    font.pixelSize: 21
                    color: 'white'
                }
            }

            Item { // scrollbar
                width: 10
                height: parent.height - 12
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                clip: true
                visible: filters.count > 5 //parent.interactive
                Rectangle {
                    width: 2
                    radius: 1
                    anchors.right: parent.right
                    anchors.rightMargin: 3
                    height: listView.visibleArea.heightRatio * (parent.height)
                    y: listView.visibleArea.yPosition * (parent.height)
                    color: '#d8d8d8'
                }
            }
        }

    }
}
