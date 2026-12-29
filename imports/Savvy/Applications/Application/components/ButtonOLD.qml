import QtQuick 1.0


Rectangle {
    width: 48
    height: 48

    MouseArea {
        id: mouse
        anchors.fill: bgGfx
        anchors.margins: -5
        onClicked: print('click')
    }

    Image {
        id: bgGfx
        x: 7
        y: 7
        source: 'images/buttonBg.png'
        visible: mouse.pressed
    }
    Image {
        id: whiteGfx
        anchors.centerIn: bgGfx
        source: 'images/dotW.png'
        visible: bgGfx.visible
    }
    Image {
        id: blackGfx
        anchors.centerIn: bgGfx
        source: 'images/dotB.png'
        visible: !bgGfx.visible
    }

}
