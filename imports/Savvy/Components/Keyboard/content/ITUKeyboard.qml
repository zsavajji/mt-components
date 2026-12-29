/*
    A multitouch ITU keyboard
 */

import QtQuick 2.0
import "itu.js" as KeyFunctions
import SPhoneLib.Touch 1.0

GenericKeyboard {
    id: container
    property bool ready

    onMouseEvent: KeyFunctions.handleMouse(x,y,pressed)
    onTouchEvent: KeyFunctions.handleTouch(touches)

    function initialize() { 
        if (!ready) {
            KeyFunctions.createKeyboard(container);
            ready = true;   
        }
    }
}

