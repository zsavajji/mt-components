/*
    Generic keyboard shell
 */

import QtQuick 2.0
import "common.js" as KeyFunctions
//import SPhoneLib.Touch 1.0

Item {
    property string language : "en"
    property bool   portrait: false
    property string type: 'normal'
    property int    doneHeight: 18

    id: container
//    color: "#2b2b2b"

    // if you want to know when something (anything) happened
    signal tap()

    // These signals are invoked directly by child keys
    signal insertKey(string key)
    signal prepareKey(string key)
    signal commitKey()
    signal deleteKey()
    signal done()
    signal cancel()

    // Property read by children
    property int modifierState: 0   // 0 = normal, 1 = shifted, 2 = num, 3 = alt
    property Timer repeatTimer : Timer { interval: 100; repeat: true }
    property Timer commitTimer : Timer { interval: 800 ; 
                                         onTriggered: { ringindex = 0; commitKey(); } }
    property int ringindex : 0

    OptionPopup {
	    id: optionPopup
	    opacity: 0
    }

    MouseArea {
        id:                clickRegion
        anchors.fill:      parent
        acceptedButtons:   Qt.LeftButton
        onEntered:         KeyFunctions.handleMouse(mouseX,mouseY,true);
        onPositionChanged: KeyFunctions.handleMouse(mouseX,mouseY,pressed); 
        onExited:          KeyFunctions.handleMouse(mouseX,mouseY,false);
        onReleased:        KeyFunctions.handleMouse(mouseX,mouseY,false);
        onClicked:         { tap() }
    }
        
//    TouchArea {
//        id:            touchArea
//        anchors.fill:  parent
//        onTouchBegin:  KeyFunctions.handleTouch(touches)
//        onTouchUpdate: KeyFunctions.handleTouch(touches)
//        onTouchEnd:    KeyFunctions.handleTouch(touches)
//    }

    function construct() { 
        KeyFunctions.createKeyboard(container, language, portrait, type, doneHeight);
    }
}
