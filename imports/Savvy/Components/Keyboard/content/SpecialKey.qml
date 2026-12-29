/*
    A SpecialKey represents a fixed-function key on the keyboard. It
    can have either text or a symbol.

    If you assign a value to 'slot', it will be used to invoke a function
    on the keyboard.  Otherwise, the 'keyvalue' will be typed into the keyboard.
 */

import QtQuick 2.0

GenericKey {
    id: container

    property string keyvalue
    property url    source : ""
    property url    altsource : ""
    property string slot

    // Only one of myImage or myText is active at a time
    Image { 
        id: myImage
        anchors { verticalCenter: parent.verticalCenter
                horizontalCenter: parent.horizontalCenter }
        opacity: (container.source == "" ? 0 : 1)
        source: container.source
    }
    
    Text {
        id: myText
        anchors { verticalCenter: parent.verticalCenter
                horizontalCenter: parent.horizontalCenter }
        text: keyvalue
        font.pixelSize: 18
        font.weight: Font.DemiBold
        font.family: "Myriad Pro"
        color: "#58595B"
        opacity: (source == "" ? 1 : 0)
    }    

    states: [
        State {
            name: "activated"
            when: presscount > 0 && altsource != ""
            PropertyChanges { target: myImage; source: altsource }
        }
    ]
}
