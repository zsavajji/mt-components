import QtQuick 2.0

/*
 *  Basic slider
 * 
 *    Value range: 0.0 to 1.0
 *    Deafult height is 30 pixels.  You probably shouldn't change this
 * 
 *  Sample use:
 * 
 *    Slider { width: 200; value: 0.2; onValueChanged: console.log("New value: "+value) }
 */

Item {
    property real   value: 0.5;
    property string onColor: "blue"
    property string offColor: "grey"

    // Working properties used internally
    property int    xpos: (container.width - inset * 2) * value + inset
    property int    inset: 5

    id: container
    height: 30

    function updateSlider(xvalue) {
	var xnew = (xvalue - inset) / (container.width - inset * 2.0);
	if ( xnew < 0.0 ) xnew = 0.0;
	if ( xnew > 1.0 ) xnew = 1.0;
	value = xnew;
    }

    Rectangle {
        id: myLeftSlide
	x: inset; y: container.height / 2 - 2
        height: 4; width: xpos - inset
        radius: 2
	color: onColor
    }

    Rectangle {
        id: myRightSlide
	x: xpos; y: container.height / 2 - 2
        height: 4; width: parent.width - xpos - inset
        radius: 2
	color: offColor
    }

    Rectangle {
	property int size: 5

	id: myHandle
	x: xpos - size
	y: container.height / 2 - size
        width: size * 2; height: size * 2
	radius: size
	color: "white"
    }

    MouseArea {
	id: myMouseArea
	anchors.fill: container
	
	onPressed: { updateSlider( mouseX ); }
	onPositionChanged: { updateSlider( mouseX ); }
    }

    states: [ 
	State { 
	    name: "active"
	    when: myMouseArea.pressed
	    PropertyChanges { target: myHandle; size: 12; }
	}
    ]
}
