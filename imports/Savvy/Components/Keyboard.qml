import QtQuick 2.0
import 'Keyboard/content'

Item {

    id: keyboard
    width: parent.width
    height: keyArea.height + 2 //48

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#4b4b4b" }
            GradientStop { position: 1.0; color: "#191919" }
        }
    }

    anchors.bottom: parent.bottom


    property string type: "normal"
    property Item nextField

    property TextView textView;

    signal open()
    onOpen: keyboard.state = 'onShow'

    signal close()
    onClose: {
        keyboard.state = 'hidden'
    }

    signal send(string msg)
    onSend: { keyboard.close() }

    signal go(string msg)
    onGo: { keyboard.close() }

    signal next(string msg)
    onNext: {
        if (type == "form") {
            keyboard.close();
            nextField.openMe();
        }
    }

    signal done(string msg)
    onDone: { keyboard.close() }

    signal tap()

    state: 'hidden'
    states: [
        State {
            name: 'hidden'
            PropertyChanges { target: keyboard; anchors.bottomMargin: -keyboard.height }
        },
        State {
            name: 'onShow'
            PropertyChanges { target: keyboard; anchors.bottomMargin: 0 }
        }
    ]

    transitions: [
        Transition {
            to: 'hidden'
            PropertyAnimation { target: keyboard; property: 'anchors.bottomMargin'; duration: 150 }
        },
        Transition {
            to: 'onShow'
            ScriptAction { script: keyArea.construct() }
            PropertyAnimation { target: keyboard; property: 'anchors.bottomMargin'; duration: 150 }
        }
    ]

//    Item { // close / cancel
//        width: 48
//        height: 48

//        anchors.bottom: parent.bottom
//        anchors.left: parent.left
//        anchors.leftMargin: 8
//        //color: 'black'

//        //        Text {
//        //            id: closeText
//        //            y: 4
//        //            font.family: savvy.fonts.light.name
//        //            font.pixelSize: 18
//        //            color: "black"
//        //            opacity: 0.6
//        //            text: "close"
//        //        }
//        Image {
//            anchors.centerIn: parent
//            source: "images/closeKB.png"
//        }

//        MouseArea {
//            anchors.fill: parent
//            //            anchors.margins: -10
//            onClicked: keyboard.close()
//        }
//    }

//    Item { // send button
//        visible: type == "normal"

//        width: 48
//        height: 48

//        anchors.bottom: parent.bottom
//        anchors.right: parent.right
//        anchors.rightMargin: 8

//        //        Text {
//        //            id: sendText
//        //            x: 16
//        //            y: 4
//        //            font.family: savvy.fonts.light.name
//        //            font.pixelSize: 18
//        //            color: "black"
//        //            opacity: 0.6
//        //            text: "send"
//        //        }

//        Image {
//            anchors.centerIn: parent
//            source: "images/sendKB.png"
//        }

//        MouseArea {
//            anchors.fill: parent
//            //            anchors.margins: -10
//            onClicked: keyboard.send(keyArea.text)
//        }
//    }


    GenericKeyboard {
        id: keyArea

        y: 2
        anchors {
            left: parent.left
            right: parent.right
            leftMargin: 3
            rightMargin: 3
        }


//        anchors { left: parent.left; right: parent.right }

        height: 210 //192
        language: "en"
        type: keyboard.type
        portrait: parent.width <= 320

        onInsertKey: {
            if (key == "\n") {
                if (type == "url") {
                    keyboard.go(keyArea.text);
                } else if (type =="form") {
                    keyboard.next(keyArea.text);
                } else if (type =="form_last") {
                    keyboard.done(keyArea.text);
                } else {
                    // HACK easy to accidentally type o, p, and l keys as the
                    // keyboard slides down, so make sure we're not in the middle
                    // of closing it before accepting a keystroke
                    if (keyboard.state != "hidden") {
                        textView.insertKey(key);
                    }
                }
            } else {
                textView.insertKey(key);
            }
        }
        onPrepareKey: { textView.prepareKey(key); }
        onCommitKey: { textView.commitKey();  }
        onDeleteKey: textView.deleteKey()
        onDone: { runtime.text = textView.text; runtime.accept(); }
        onCancel: console.log("Canceling")
        onTap: { keyboard.tap() }

        //        Component.onCompleted: {
        //            keyArea.construct();
        //        }
    }

}
