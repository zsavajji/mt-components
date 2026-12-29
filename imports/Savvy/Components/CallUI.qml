import QtQuick 2.0
import "../Models"

Item {
    id: callUI
    width: savvy.width
    height: savvy.height

    property bool open: state != "default"

    property int dialDelay: savvy.dualSIM.askForSim ? 2000 : 4000
    property int callDelay: 1000

    property int number: 0
    property variant contact;
    property int simNum: 1
    property int globalSimNum: savvy.dualSIM.voiceSIM

    onGlobalSimNumChanged: {
       simNum = globalSimNum
    }

    property int callDuration: 0
    property bool calling: false

    property bool statusOpen: savvy.status.state == "simSelectionOpened"

    onStatusOpenChanged: {
        if (state == "dialing" || state == "chooseSim") {
            if (statusOpen) {
                timer.stop()
            } else {
                timer.interval = 500
                timer.restart()
            }
        }
    }

    function makeCall(num, contactIdx, sim) {
        if (state == "default") {
            number = num
            if (contactIdx > -1) contact = savvy.models.contactsModel.get(contactIdx)
            simNum = savvy.dualSIM.voiceSIM
            if (sim) {
                if (savvy.dualSIM.replySim) simNum = sim
            }

            state = "dialing"
        }
    }

    function endCall() {
        callTimer.stop()
        savvy.status.clickable = true
        state = "default"
    }

    function receiveCall(num, contactIdx, sim) {
    }

    Timer {
        id: callTimer
        interval: 1000
        repeat: true
        onTriggered: increaseCallTime(1)
    }

    function increaseCallTime(t) {
        callDuration += t
        var str = "0" + callDuration
        txtState.text = "0:" + str.substr(-2)
    }

    Timer {
        id: timer
        interval: dialDelay
        repeat: true
        onTriggered: callUI.nextState()
    }

    function nextState() {
        switch (state) {
        case "dialing":
            if (savvy.dualSIM.askForSim ) {
                state = "chooseSim"
                savvy.status.timerChooseSim()
            } else {
                state = "calling"
            }
            break;
        case "chooseSim":
            state = "calling"
            break;
        case "calling":
            state = "connected"
            timer.stop()
            break;
        }
    }

    state: "default"
    states: [
        State {
            name: "default" // hidden
        },
        State {
            name: "dialing"
            PropertyChanges { target: panel; y: savvy.status.statusHeight - 20 }
            PropertyChanges { target: tint; opacity: 0.7 }
            PropertyChanges { target: timer; interval: dialDelay }
            PropertyChanges { target: callUI; calling: true }
        },
        State {
            name: "chooseSim"
            extend: "dialing"
            PropertyChanges { target: timer; interval: 500 }
        },
        State {
            name: "calling"
            extend: "dialing"
            PropertyChanges { target: txtState; text: savvy.languages.current.s536 }
            PropertyChanges { target: timer; interval: callDelay }
        },
        State {
            name: "connected"
            extend: "dialing"
            PropertyChanges { target: panel; height: 480 }
            PropertyChanges { target: txtState; text: "0:00" }
//            PropertyChanges { target: endCallButton; visible: true }
        },
        State {
            name: "ringing"
        },
        State {
            name: "reject"
        },
        State {
            name: "accept"
        }
    ]

    transitions: [
        Transition {
            from: "default"
            PropertyAnimation { target: panel; property: "y"}
            PropertyAnimation { target: tint; property: "opacity"}
            ScriptAction { script: timer.restart() }
        },
        Transition {
            from: "calling"
            to: "connected"
            PropertyAnimation { target: panel; property: "height"}
            ScriptAction { script: {
                    callDuration = 0
                    callTimer.restart()
                    savvy.status.clickable = false}
            }
        },
        Transition {
            to: "default"
            PropertyAnimation { target: panel; property: "y"}
        }
    ]

    MouseArea {
        anchors.fill: parent
        onClicked: {}
        visible: callUI.state != 'default'
    }

    Rectangle {
        id: tint
        anchors.fill: parent
        color: "black"
        opacity: 0
        MouseArea { anchors.fill: parent }
    }

    Rectangle {
        id: panel
        width: parent.width
        height: 480
        y: -panel.height
        clip: true

        Image {
            y: 129
            source: contact ? contact.img : ''
            anchors.horizontalCenter: parent.horizontalCenter
            width: 380
            height: 380
            smooth: true
        }

        Image {
            anchors.bottom: parent.bottom
            source: 'images/call.png'
        }

        Image {
            x: 33
            y: 178
            visible: callUI.state == 'connected'
            source: 'images/incallbuttons.png'
        }

        Item {
            id: infoPanel
            width: parent.width
            height: 100

            Column { // name
                spacing: -6
                anchors.left: parent.left
                anchors.leftMargin: 11
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 7
                Text { // first
                    text: contact ? contact.first : ""
                    font.family: savvy.fonts.regular.name
                    font.pixelSize: 28
                    font.weight: Font.Bold
                    color: "white"
                }
                Text { // last
                    text: contact ? contact.last : ""
                    font.family: savvy.fonts.regular.name
                    font.pixelSize: 28
                    color: "white"
                }
            }

            Row {
                spacing: 5
                y: 97
                anchors.left: parent.left
                anchors.leftMargin: 14
                Item { // sim icon
                    width: simImg.width
                    height: simImg.height
                    Image {
                        id: simImg
                        source: 'images/simIconW.png'
                        opacity: .6
                    }
                    Text { // sim number
                        anchors.centerIn: simImg
                        text: simNum
                        font.family: savvy.fonts.bold.name
                        font.pixelSize: 10
                    }
                }
                Text {
                    y: -3
                    text: savvy.dualSIM.voiceSIM == 1 ? savvy.dualSIM.simOperator1 + ' - ' + savvy.dualSIM.simName1 : savvy.dualSIM.simOperator2 + ' - ' + savvy.dualSIM.simName2
                    color: 'white'
                    font.family: savvy.fonts.bold.name
                    font.pixelSize: 14
                }
            }

            Text { // state
                id: txtState
                y: 94
                anchors.right: parent.right
                anchors.rightMargin: 12
                text: savvy.languages.current.s537
                color: "white"
                font.family: savvy.fonts.bold.name
                font.pixelSize: 14
            }

            Column {
                spacing: 7
                anchors.right: parent.right
                anchors.rightMargin: 11
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 12
                y: 10


            }
        }
        Item {
            id: endCallButton
            width: 222
            height: 40
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 16
            MouseArea {
                anchors.fill: parent
                onClicked: endCall()
            }
        }
    }
}
