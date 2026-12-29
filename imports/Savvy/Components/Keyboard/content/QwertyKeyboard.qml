/*
    A landscape-orientation QWERTY keyboard.
 */

import QtQuick 2.0
import "qwerty.js" as KeyFunctions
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
