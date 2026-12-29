import QtQuick 2.0

/*
 *  Row of several text buttons, used for switching state.
 * 
 *  Sample use:
 * 
 *    SRadioRow {
 *       SRadioRowButton { text: "Btn1" }
 *       SRadioRowButton { text: "Btn2" }
 *       SRadioRowButton { text: "Btn3" }
 *    }
 */

Rectangle {
    id: container

    // Move the children inside to line them up correctly
    default property alias children: myRow.children
    property alias text: myRow.activeText

    onTextChanged: {
	for (var i=0;i<children.length;i++) {
	    children[i].selected = (children[i].text == text);
	}
    }

    Rectangle {
        x: 0; y: myRow.height / 2 - 1
	width: parent.width; height: 3
	color: "#448"
    }

    Row {
	id: myRow
	x: 6
	width: parent.width - 8
	height: parent.height
	spacing: 6
	property int childWidth: (width - 6 * (children.length - 1)) / children.length
	property string activeText
    }
}
