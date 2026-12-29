/*
   Multi-line text region for text entry
 */

import QtQuick 2.0

Item {
    id: container
    property alias text : editArea.text
    property alias color : editArea.color
    property alias paintedHeight : editArea.paintedHeight

    Flickable {
        id: flick
        clip: true
        contentWidth: editArea.paintedWidth
        contentHeight: editArea.paintedHeight
        anchors { fill: parent } // ; leftMargin: 4; rightMargin: 4 }
                
        function ensureVisible(r) {
             if (contentX >= r.x) contentX = r.x;
                else if (contentX+width <= r.x+r.width) contentX = r.x+r.width-width;
                if (contentY >= r.y) contentY = r.y;
                else if (contentY+height <= r.y+r.height) contentY = r.y+r.height-height;
        }
    
        Component {
            id: myCursor
            Item {
                Rectangle {
                    id: myCursorRect
                    color: "black"
                    anchors.centerIn: parent
                    width: 2; height: parent.height * 0.8

                    SequentialAnimation {
                        running: editArea.focus
                        loops: Animation.Infinite
    // Scale up/down
/*
                        PauseAnimation { duration: 400 }
                        NumberAnimation { target: myCursorRect; property: "scale"; 
                                            to: 0; duration: 100 }
                        PauseAnimation { duration: 400 }
                        NumberAnimation { target: myCursorRect; property: "scale"; 
                                            to: 1.0; duration: 100 }
*/    
    // Basic blink
                        PauseAnimation { duration: 500 }
                        PropertyAction { target: myCursorRect; property: "opacity"; value: 0 }
                        PauseAnimation { duration: 500 }
                        PropertyAction { target: myCursorRect; property: "opacity"; value: 1 }

    // Fade in/out
//                        NumberAnimation { target: myCursorRect; property: "opacity";
//                                          to: 1.0; duration: 500 }
//                        NumberAnimation { target: myCursorRect; property: "opacity";
//                                          to: 0.0; duration: 500 }
                    }
                }
            }
        }

        TextEdit {
            id: editArea
//            focus: true     // Force focus - if we have a keyboard, we can use it now
            //x: 2; y: 2
            width: flick.width - 4   // Height will take care of itself
            wrapMode: TextEdit.Wrap
//            font { family: "Nokia Pure Text";
//                   pixelSize: 16 }

            font.family: savvy.fonts.light.name
            font.pixelSize: 16

            activeFocusOnPress: false
            onCursorRectangleChanged: flick.ensureVisible(cursorRectangle)
            cursorDelegate: myCursor
    	    color: "black"
        }
    }

    function insertKey(c) {
        var cp = editArea.cursorPosition;
        var str = editArea.text;
        var len = str.length;

        if (cp == len) 
            editArea.text = str+c;
        else if (cp == 0)
            editArea.text = c+str;
        else
            editArea.text = str.substr(0,cp)+c+str.substr(cp);

        editArea.cursorPosition = cp + c.length;  
    }

    function prepareKey(c) {
        var ss = editArea.selectionStart;
        var se = editArea.selectionEnd;

        var str = editArea.text;
        var len = str.length;
        
        if (se == len) 
            editArea.text = str.substr(0,ss)+c;
        else if (ss == 0)
            editArea.text = c+str.substr(se)
        else
            editArea.text = str.substr(0,ss)+c+str.substr(se);
        editArea.select(ss, ss+c.length);
    }

    function commitKey() {
        var ss = editArea.selectionStart;
        var se = editArea.selectionEnd;
        if (ss < se)
            editArea.select(se,se); 
    }

    function deleteKey() {
        var cp = editArea.cursorPosition;
        if (cp > 0) {
            var str = editArea.text;
            var len = str.length;
            if (cp == len) 
                editArea.text = str.substr(0,cp-1);
            else
                editArea.text = str.substr(0,cp-1)+str.substr(cp);
            editArea.cursorPosition = cp - 1;
        }        
    }

    function setText(v) {
        console.log("Setting text to: '"+v+"'");
        editArea.text = v;
        var len = v.length;
        editArea.select(len,len);
    }
}
