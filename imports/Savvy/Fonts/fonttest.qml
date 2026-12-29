import QtQuick 2.0

 Rectangle {
     width: 200; height: 200

     FontLoader {
         id: lightFont
         source: "NokiaPureLight.ttf"
     }
     FontLoader {
         id: normalFont
         source: "NokiaPure.ttf"
     }
     FontLoader {
         id: boldFont
         source: "NokiaPureBold.ttf"
     }



     Text {
	id: normal
	text: "Nokia Pure"
        font.family: "Nokia Pure Bold" //normalFont.name
	font.pointSize: 20
     }
     Text {
	id: light
	anchors.top: normal.bottom
	font.family: "Nokia Pure Light" //lightFont.name
	text: "Nokia Pure"
	font.pointSize: 20

     }
     Text {
	id: bold
	anchors.top: light.bottom
	font.family: "Nokia Pure Text" //boldFont.name
	font.pointSize: 20

	text: "Nokia Pure"
     }


 }

