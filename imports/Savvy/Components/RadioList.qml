import QtQuick 2.0
import Savvy.Style 1.0 // SavvyStyle: was the root object "savvy"
Item {

    id: radioList

    property ListModel items: ListModel{}
    property Component delegate: Item {}

    property int selection: 0

    Column {
        Repeater {
            model: items
            delegate: Item {
                property bool selected: false
                width: itemWidth
                height: 52
                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    text: title
                    font.family: SavvyStyle.fonts.light.name
                    font.pixelSize: 20
                    color: "#ffffff"
                }
                Image {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                    source: selection == index ? "images/radioOn.png" : "images/radioOff.png"
                }
                MouseArea {
                    anchors.fill: parent
                    onClicked: selection = index
                }
            }
        }
    }

}
