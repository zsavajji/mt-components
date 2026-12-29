/*
    A ModifierKey represents a modifier key.  It can either have text
    or a symbol.  

    We assume that the parent has an integer "modifierState" property.
    This property is compared to the "targetModifierState" property.  When
    they match, the ModifierKey is activated (either the text turns blue
    or the alternate image source is displayed).
 */

import QtQuick 2.0

GenericKey {
    id: container

    property string keyvalue
    property url source : ""
    property url altsource
    property int targetModifierState
    property bool locked

    isModifier: true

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
            when: parent.modifierState == targetModifierState
            PropertyChanges { target: myImage; source: altsource }
            PropertyChanges { target: myText; color: "#00aeef" }
        }
    ]
}
