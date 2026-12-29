import QtQuick 2.0
import Savvy.Style 1.0 // SavvyStyle: was the root object "savvy"

Rectangle {
    id: button

    property alias text: label.text
    property alias textColor: label.color

    signal clicked ()

    width: label.paintedWidth + 16
    height: label.paintedHeight + 8
    radius: 10
    color: '#FFFFFF'

    MouseArea {
        id: ma
        anchors.fill: parent
        onClicked: button.clicked ()
    }

    Text {
        id: label
        anchors.centerIn: parent
        font.family: SavvyStyle.fonts.bold.name
        font.bold: true
        font.pixelSize: 16
    }

    Rectangle {
        anchors.fill: parent
        radius: 10
        color: '#808080'
        opacity: ma.pressed ? 0.5 : 0
    }
}
