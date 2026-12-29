/*
 * Base class for keyboard keys
 */

import QtQuick 2.0

Item {
    id: container

    property int  presscount
    property bool acceptSlide : true
    property bool autorepeat
    property bool isModifier      // Modifier keys can be pressed with other keys
    property string bgcolor: 'dark'

    signal pressed(variant item, bool isSlide)     // Key pressed.  Note that we pass this item
    signal released(variant item, bool isSlide)    // Key released
    signal repeat(variant item)


    BorderImage {
        anchors.fill: parent
        anchors.margins: 2
        source: 'keyGfx' + bgcolor + '.png'
        border { left: 10; top: 10; right: 10; bottom: 10 }
    }

/*
    Rectangle {
        id: myHighlight
        anchors.fill: parent
        radius: 5
        opacity: 0
        color: "#00aeef"

        states: [
            State {
                name: "active"
                when: presscount != 0
                PropertyChanges { target: myHighlight; opacity: 1 }
            }
        ]
    }
*/
}
