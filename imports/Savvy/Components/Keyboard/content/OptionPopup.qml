import QtQuick 2.0

Item {
    property int cx
//    property alias text: myText.text
    property string text
    property string current

    id: container
    height: imageLeft.height
    width: myRow.width + 20

    signal fired(string value);

    BorderImage {
	    id: imageLeft
	    anchors { left: parent.left; right: imageCenter.left }
	    source: "option_left.png"
	    horizontalTileMode: BorderImage.Repeat
	    border.left: 8
    }

    Image {
	    id: imageCenter
	    anchors { left: parent.left; leftMargin: Math.floor(cx - width / 2); }
	    source: "option_center.png"
    }

    BorderImage {
	    id: imageRight
	    anchors { left: imageCenter.right; right: parent.right }
	    source: "option_right.png"
	    horizontalTileMode: BorderImage.Repeat
	    border.right: 8
    }

    Row {
	id: myRow
	anchors { horizontalCenter: parent.horizontalCenter; top: parent.top; topMargin: 5 }
	Repeater {
	    id: myRepeater
	    Item {
		width: 34
		height: 60
		property alias text: myText.text
		
		Rectangle {
		    id: myRect
		    anchors.fill: parent
		    opacity: 0
		    color: "white"
		    radius: 4
		}

		Text {
		    id: myText
		    anchors { horizontalCenter: parent.horizontalCenter; bottom: parent.bottom }
		    text: modelData
		    font.pixelSize: 50
            font.family: "Nokia Pure Text"
		    color: "white"
		}

		states: [
		    State {
			name: "active"
			when: current == modelData
//			PropertyChanges { target: myRect; opacity: 0.9 }
			PropertyChanges { target: myText; color: "#1c97ff" }
		    }
		]

	    }
	}
    }

    function setCurrent(item) {
	if (item && typeof(item.text) != "undefined")
	    container.current = item.text;
    }

    MouseArea {
	anchors.fill: myRow
	onPressed: { setCurrent(myRow.childAt(mouseX,mouseY)); }
	onPositionChanged: { setCurrent(myRow.childAt(mouseX,mouseY)); }
//	onPositionChanged: { var item = myRow.childAt(mouseX,mouseY); container.current = item.text; }
	onReleased: { fired(container.current); }
    }
    
    function setText(s) {
	myRepeater.model = s.split("");
    }
}