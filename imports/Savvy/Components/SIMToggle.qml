import QtQuick 2.0

Item {

    id: simToggle

    property int value: 1

    function toggle() {
        value = (value == 1 ? 2 : 1)
    }

    onValueChanged: {
        setState()
    }

    width: 280
    height: 40

    function setState() {
        simToggle.state = ""
        state = (value == 1) ? 'sim1' : 'sim2'
    }

    state: "sim1"
    states: [
        State {
            name: "sim1"
            PropertyChanges {
                target: marker
                x: 5
            }
        },
        State {
            name: "sim2"
            PropertyChanges {
                target: marker
                x: 140
            }
        }
    ]

    transitions: [
        Transition {
            NumberAnimation { target: marker; property: "x"; duration: 50 }
        }
    ]

    BorderImage {
        anchors.fill: parent
        border.top: 19
        border.bottom: 19
        border.left: 19
        border.right: 19
        source: "images/simToggleOutline.png"
    }

    Rectangle {
        id: marker
        width: 136
        height: 30
        radius: 12
        color: savvy.accentColor
        smooth: true
        x: 5
        anchors.verticalCenter: parent.verticalCenter
    }

    Image {
        id: sim1Icon
        source: marker.x > 75 ? "images/simIconG.png" : "images/simIconW.png"
        x: 15
        anchors.verticalCenter: marker.verticalCenter
        Text {
            text: "1"
            font.family: savvy.fonts.bold.name
            font.pixelSize: 10
            anchors.centerIn: parent
            color: marker.x > 75 ? "black" : savvy.accentColor
        }
    }
    Text {
        id: sim1txt
        anchors.verticalCenter: marker.verticalCenter
        anchors.left: sim1Icon.right
        anchors.leftMargin: 5
        text: savvy.dualSIM.simOperator1
        font.family: savvy.fonts.regular.name
        font.pixelSize: 14
        color: marker.x > 75 ? "grey" : "white"
    }
    Image {
        id: sim2Icon
        source: marker.x > 75 ? "images/simIconW.png" : "images/simIconG.png"
        x: 150
        anchors.verticalCenter: marker.verticalCenter
        Text {
            text: "2"
            font.family: savvy.fonts.bold.name
            font.pixelSize: 10
            anchors.centerIn: parent
            color: marker.x > 75 ? savvy.accentColor : "black"
        }
    }
    Text {
        id: sim2txt
        anchors.verticalCenter: marker.verticalCenter
        anchors.left: sim2Icon.right
        anchors.leftMargin: 5
        text: savvy.dualSIM.simOperator2
        font.family: savvy.fonts.regular.name
        font.pixelSize: 14
        color: marker.x > 75 ? "white" : "grey"
    }

    MouseArea {
        anchors.fill: parent
        drag.target: marker
        drag.minimumX: 5
        drag.maximumX: 139
        drag.axis: Drag.XAxis

        onClicked: toggle()
        onReleased: {
            if (drag.active) {
                value = (marker.x < 75) ? 1 : 2
                setState()
            }
        }

    }

}
