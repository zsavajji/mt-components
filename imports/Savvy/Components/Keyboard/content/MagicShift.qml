/*
    The Magic Shift key changes changes based on modifier state
 */

import QtQuick 2.0

GenericKey {
    id: container

    property url source : ""
    property url altsource
    property url optsource1
    property url optsource2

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
            when: parent.modifierState == 1
            PropertyChanges { target: myImage; source: altsource }
        },
        State {
            name: "alt1"
            when: parent.modifierState == 2
            PropertyChanges { target: myImage; source: optsource1 }
        },
        State {
            name: "alt2"
            when: parent.modifierState == 3
            PropertyChanges { target: myImage; source: optsource2 }
        }
    ]
}