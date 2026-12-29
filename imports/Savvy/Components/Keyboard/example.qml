import QtQuick 2.0
import "content"
import '../../Components'
Rectangle {
    id: screen
    width: 320
    height: 480

    TextView {
        id: textArea
        anchors { left: parent.left; top: parent.top;
                    right: parent.right; bottom: keyArea.top }
    }

    Keyboard {
        id: keyArea
        textView: textArea
        Component.onCompleted: keyArea.open()
    }

//    GenericKeyboard {
//        id: keyArea
//        anchors { left: parent.left; right: parent.right; bottom: parent.bottom }

//        height: 192
//        language: "en"
//        type: "normal"
//        portrait: (screen.width < screen.height)

//        onInsertKey: textArea.insertKey(key)
//        onPrepareKey: { textArea.prepareKey(key); }
//        onCommitKey: { textArea.commitKey(); }
//        onDeleteKey: textArea.deleteKey()
//        onDone: { runtime.text = textArea.text; runtime.accept(); }
//        onCancel: console.log("Canceling")

//        Component.onCompleted: {
//            keyArea.construct();
//        }
//    }
}
