import QtQuick 2.0

Item {
    id: button
    width: img.height
    height: img.height

    property bool hilight: false
    property bool active: true
    property bool darkVersion: false
    property string path: darkVersion ? 'images/button/dark/' : 'images/button/light/'

    property string title: ''
    property string gfxState: mouse.pressed ? 'pressed' : hilight ? 'hilight' : 'normal'

    signal clicked

    BorderImage {
        id: img
        width: parent.width
        border.left: 18
        border.right: 18
        border.top: 18
        border.bottom: 18
        source: path + (active ? gfxState + '.png' : 'disabled.png')
//        visible:  active
    }

    Text {
        text: title
        font.family: savvy.fonts.regular.name
        font.weight: Font.Bold
        font.pixelSize: 14
        color: darkVersion ? 'black' : 'white'
        anchors.centerIn: parent
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        enabled: active
        onClicked: {
            button.clicked()
        }
    }

}
