import QtQuick 2.0
import Savvy.Style 1.0 // SavvyStyle: was the root object "savvy"

Item {

    property ListModel options: ListModel {}
//  ListElement {name: "Option 1"}

    property int selection: 0
    property int minHeight: 48
    property bool isWhite: true
    property bool open: optionsList.state == 'open'

    id: optionsList

    width: 48
    height: listBg.height + minHeight

    onHeightChanged: parent.height = height

    state: 'default'
    states: [
        State {
            name: 'default' // closed
        },
        State {
            name: 'open'
            PropertyChanges { target: optionsList; z: 10 }
            PropertyChanges { target: listBg ; height: Math.min(184, options.count*52) }
            PropertyChanges { target: rules ; visible: true }
            PropertyChanges { target: listView ; interactive: true } // TODO if has 5 items?
            PropertyChanges { target: opacityMask; visible: true }
        }
    ]

    transitions: [
        Transition {
            reversible: true
            SequentialAnimation {
                ParallelAnimation {
                    PropertyAction { target: rules; property: 'visible'; value: false }
                    PropertyAction { target: rules; property: 'visible'; value: true }
                    NumberAnimation { target: optionsList; property: 'height'; duration: 100 }
                    NumberAnimation { target: listBg; property: 'height'; duration: 100 }
                }
                ScriptAction { script: listView.positionViewAtBeginning() }
            }
        }
    ]

    function chooseOption(idx) {
        if (optionsList.state == 'default') {
            optionsList.state = 'open'
        } else {
            optionsList.state = 'default'
            print("chooseOption(" + idx + ")")
        }
    }

    Rectangle { // opacity mask
        id: opacityMask
        visible: false

        width: listBg.width
        height: 480-20 // 20 is status height
        anchors.right: listBg.right
        color: isWhite ? '#99ffffff' : '#99000000' // at 60%
    }

    MouseArea {
        x: -optionsList.x
        width: 320
        height: 480
        onClicked: optionsList.state = 'default'
        visible: optionsList.state == 'open'
    }

    MouseArea {
        id: mouse
        anchors.fill: iconGfx
        anchors.margins: -5
        onClicked: optionsList.state = optionsList.state == 'open' ? 'default' : 'open'
    }

    Item {
        id: iconGfx
        width: 48
        height: 48

        property color color: mouse.pressed ? SavvyStyle.accentColor : isWhite ? 'black' : 'white'
        Column {
            anchors.verticalCenter: parent.verticalCenter
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 3
            Repeater {
                model: 3
                Rectangle {
                    width: 16
                    height: 3
                    radius: 1.5
                    color: iconGfx.color
                }
            }
        }
    }

    Item {
        id: listBg
        width: 320
        height: 0
        x: -optionsList.x
        y: 48

        ListView {
            id: listView
            anchors.fill: parent
            clip: true
            interactive: false
            model: options
            delegate:
                Item {
                width: 320
                height: 52
                Rectangle {
                    id: bg
                    anchors.fill: parent
                    color: '#20000000'
                    visible: itemMouse.pressed
                }
                MouseArea {
                    id: itemMouse
                    width: parent.width
                    height: parent.height
                    onClicked: chooseOption(index)
                }
                Text { // title
                    y: 15
                    anchors.right: parent.right
                    anchors.rightMargin: 18
                    text: name
                    //font.family: SavvyStyle.fonts.regular.name
                    font.pixelSize: 19
                    color: optionsList.isWhite ? 'black' : 'white'
                }
            }

            Item { // scrollbar
                width: 16
                height: parent.height - 24
                anchors.verticalCenter: parent.verticalCenter
                clip: true
                visible: options.count > 3 //parent.interactive
                Rectangle {
                    width: 2
                    radius: 1
                    anchors.left: parent.left
                    anchors.leftMargin: 11
                    height: listView.visibleArea.heightRatio * (parent.height)
                    y: listView.visibleArea.yPosition * (parent.height)
                    color: isWhite ? '#242424' : '#d8d8d8'
                }
            }



        }
        Rectangle {
            id: rules
            x: 11
            width: parent.width - 22
            height: 1
            color: SavvyStyle.accentColor
            visible: false
        }
        Rectangle {
            x: 11
            width: parent.width - 22
            height: 1
            color: SavvyStyle.accentColor
            anchors.bottom: parent.bottom
            visible: rules.visible
        }
    }

}
