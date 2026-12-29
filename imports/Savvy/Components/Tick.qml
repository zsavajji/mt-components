import QtQuick 2.0

Item {
    id: tick

    property bool value: true

    signal clicked ()

    width: img.width
    height: img.height

    Image {
        id: img
        source: tick.value ? "images/tickOn.png" : "images/tickOff.png"
    }
    MouseArea {
        anchors.fill: parent
        onClicked: {
            tick.clicked()
            tick.value = !tick.value
        }
    }
}
