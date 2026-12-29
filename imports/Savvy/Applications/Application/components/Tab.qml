import QtQuick 2.0

Item {
    width: 80
    height: press.height
    property bool active: false
    property bool darkVersion: false
    property string icon: "images/toobar/contacts.png"
    property string pressedImage: darkVersion ? "images/toolbar/selectorDark.png" : "images/toolbar/selector.png"
    property int edge: 0 // -1 = left, 1 = right
    signal clickButton
    signal pressButton

    BorderImage {
        id: press
        width: edge == 0 ? parent.width : parent.width+20
        x: edge == -1 ? -20 : 0
        border.left: 20
        border.right: 20
        border.top: 0
        border.bottom: 0
        source: pressedImage
        visible:  active
    }

    Image {
        source: active ? icon + 'Blue.png' : icon + '.png'
        anchors.centerIn: parent
    }

    MouseArea {
        anchors.fill: parent
        onPressed:  pressButton()
        onReleased: clickButton()
    }

}
