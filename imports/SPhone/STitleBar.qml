/*
    Core title bar at top of screen
    
    The height of this element is fixed
    
    Design source: 20100925_Cheeky_Toolkit_MF_07.ai
 */

import QtQuick 2.0
import "sdefaults.js" as SDefaults

Item {
    id: container
    height: 42
    property alias title: myTitle.text

    Rectangle {
        color: SDefaults.highlightColor
        x: 6; y: 40; height: 2; width: parent.width - 13
    }

    // ### Should we force lowercase?
    Text { 
        id: myTitle
        x: 52; y: 10; height: 24; width: parent.width - 100
        font.pixelSize: 20
        color: SDefaults.highlightColor
    }
}