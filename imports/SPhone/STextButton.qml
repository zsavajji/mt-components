import QtQuick 2.0

/*
 *  Simple text button
 * 
 *  Sample use:
 * 
 *    STextButton { text: "Press Me"; on
 */

Item {
    id: container
    signal clicked

    property string text
    property bool active: true
    property alias buttonColor : buttonRect.color
    property alias textColor : btnText.color
    
    Rectangle {
        id: buttonRect
	width: container.width
	height: container.height
	color: active ? (btnMouseArea.pressed ? "#448" : "#226") : "#222"
	radius: 10
    }
    
    Text { 
	id: btnText
	text: container.text
	color: "white"; 
	anchors.fill: container
	verticalAlignment: Text.AlignVCenter
	horizontalAlignment: Text.AlignHCenter
	font.pixelSize: 14
    }
    
    MouseArea {
	id: btnMouseArea
	anchors.fill: container
	onClicked: { if (active) container.clicked(); }
    }
}
