import QtQuick 2.0

Item {
    id: container
    signal selected(string value)
    signal deselected()

    property string text
    property bool selected

    width: parent.childWidth
    height: parent.height
    
    function handleClick() {
	if (selected) { parent.activeText = ""; }
	else          { parent.activeText = text; }
    }

    Rectangle {
	width: container.width
	height: container.height
	color:(btnMouseArea.pressed ? "#448" : (selected ? "#666" : "#226"))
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
	onClicked: handleClick();
    }
}
