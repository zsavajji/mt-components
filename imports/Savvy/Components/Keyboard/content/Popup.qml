import QtQuick 2.0

Item {
    property alias text: myText.text
    property variant activeItem

    property Timer optTimer : Timer { interval: 800 }

    width: myBackground.width
    height: myBackground.height

    Image {
     	id: myBackground
	    source: "popup.png"
    }    

    Text {
        id: myText
    	anchors {
            horizontalCenter: parent.horizontalCenter
	        top: parent.top
	        topMargin: -3
    	}
        font.pixelSize: 50
        font.family: "Nokia Pure Text"
    	color: "white"
    }
}

