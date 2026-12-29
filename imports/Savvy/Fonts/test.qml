
import QtQuick 2.0
Rectangle {
     width: 200; height: 200
     FontLoader {
         id: lightFont
         source: "NokiaPureLight.ttf"
     }
     FontLoader {
         id: chineseFont
         source: "simhei.ttf"
     }

Column {
     Text {
                    id: normal
                    text: "Nokia Pure"
        font.family: "Nokia Pure Bold" //normalFont.name
                    font.pointSize: 20
     }

     Text {
                    id: chinese
//                    anchors.top: light.bottom
                    font.family: lightFont.name // "黑体" //boldFont.name
                    font.pointSize: 20
                    text: "黑体"
     }
}
}
