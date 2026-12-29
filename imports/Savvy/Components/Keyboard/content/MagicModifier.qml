/*
    The MagicModifier key switches the modifier state from normal (0,1)
    to optional (2,3)
 */

import QtQuick 2.0

GenericKey {
    id: container

    property url source : ""
    property url altsource

    isModifier: true

    // Only one of myImage or myText is active at a time
    Image { 
        id: myImage
        anchors { verticalCenter: parent.verticalCenter
                horizontalCenter: parent.horizontalCenter }
        source: container.source
    }
    
    states: [
        State {
            name: "activated"
            when: parent.modifierState > 1
            PropertyChanges { target: myImage; source: altsource }
        }
    ]
}