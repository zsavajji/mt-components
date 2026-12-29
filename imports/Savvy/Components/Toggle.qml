import QtQuick 2.0

Item {

    property bool value: true

    function toggle() {
        value = !value
    }

    width: img1.width
    height: img1.height

    Image {
        id: img1
        source: "images/toggleOn.png"
        visible: value
    }
    Image {
        id: img2
        source: "images/toggleOff.png"
        visible: !value
    }

    MouseArea {
        anchors.fill: parent
        onClicked: toggle()
    }
}
