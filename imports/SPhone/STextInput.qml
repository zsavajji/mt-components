/*
    A basic text input box with a border and default text
    
    STextInput has a fixed height.
    
    Design source: 20100925_Cheeky_Toolkit_MF_07.ai
 */

import QtQuick 2.0
import "sdefaults.js" as SDefaults

Item {
    id: container
    height: 52 
    property int inputMethodHints
    property alias text: myTextInput.text
    property string textHint : "Enter text here"

    Rectangle {
        color: "#808080"
        opacity: 0.25
        anchors.fill: parent
    }

    BorderImage {
        x: 6; y: 10; height: 30; width: parent.width - 12
        source: "STextBox.png"
        border { top: 7; bottom: 7; left: 7; right: 7 }
        horizontalTileMode: BorderImage.Repeat
        verticalTileMode: BorderImage.Repeat

        Text {
            id: myTextHint
            x: 6; y: 2
            font.pixelSize: 16
            font.letterSpacing: -0.8
            text: textHint  
            color: SDefaults.hintColor
            opacity: 0
        }

        Rectangle {
            id: myHighlightRect
            anchors.fill: parent
            border { width: 2; color: SDefaults.highlightColor }
            radius: 5
            opacity: 0
        }
     
        TextInput {
            id: myTextInput
            x: 6; y: 2; width: parent.width - 12
            font.pixelSize: 16
            echoMode: (container.inputMethodHints & Qt.ImhHiddenText 
                        ? TextInput.Password : TextInput.Normal)
            inputMethodHints: container.inputMethodHints
            cursorDelegate: Item {}
        }

        states: State { 
            name: "active"
            when: myTextInput.activeFocus
            PropertyChanges { target: myHighlightRect; opacity: 1 }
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