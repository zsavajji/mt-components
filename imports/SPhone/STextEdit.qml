/*
    A text entry box that supports multiple lines with a border and default text

    STextEdit does not have a fixed height or width.  It expands in height
    to fit the available text.
    
    Design source: 20100925_Cheeky_Toolkit_MF_07.ai
 */

import QtQuick 2.0
import "sdefaults.js" as SDefaults

Item {
    id: container
    height: myBorder.height + 20
    property alias inputMethodHints: myTextInput.inputMethodHints
    property alias text: myTextInput.text
    property string textHint : "Enter text here"

    Rectangle {
        color: "#808080"
        opacity: 0.25
        anchors.fill: parent
    }

    BorderImage {
        id: myBorder
        x: 6; y: 10; height: myTextInput.height + 12; width: parent.width - 12
        source: "STextBox.png"
        border { top: 7; bottom: 7; left: 7; right: 7 }
        horizontalTileMode: BorderImage.Repeat
        verticalTileMode: BorderImage.Stretch

        Text {
            id: myTextHint
            x: 6; y: 2
            font.pixelSize: 16
            font.letterSpacing: -0.8
            text: textHint  
            color: SDefaults.hintColor
            opacity: 0
        }

        TextEdit {
            id: myTextInput
            x: 6; y: 2; width: parent.width - 12; // height: parent.height - 8
            font.pixelSize: 16
            wrapMode: TextEdit.WordWrap
        }
    }

    states: [
        State {
            name: "empty"
            when: text.length == 0 && !myTextInput.activeFocus
            PropertyChanges {
                target: myTextHint
                opacity: 1
            }
        }
    ]
}