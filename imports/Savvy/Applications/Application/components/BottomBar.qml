import QtQuick 2.0
import Savvy.Style 1.0 // SavvyStyle: was the root object "savvy"

Item {
    id: bottomElement
    width: parent ? parent.width : 320 // was savvy.width
    height: 48
    property ListModel listModel
    property string pressedImage: ''
    property int currentIndex: 0
    property int leftMargin: 0
    property bool darkVersion: false
    signal click

    Image {
        id: bg
        source: darkVersion ? 'images/toolbar/bgDark.png' : 'images/toolbar/bg.png'
    }

    MouseArea {
        // stop click dropping to lower layers
        anchors.fill: parent
        onClicked: {}
    }

    Row {
        id: icons
        anchors.top: bg.top
        anchors.left: bg.left
        anchors.leftMargin: leftMargin
        width: bottomElement.width - bottomElement.leftMargin
        Repeater {
            model: listModel
            Tab {
                width: icons.width / listModel.count
                icon: 'images/toolbar/' + model.icon
                active: index == bottomElement.currentIndex
                edge: 0
                darkVersion: bottomElement.darkVersion
                onPressButton: {
                    bottomElement.currentIndex = index;
                    bottomElement.click();
                }
                Component.onCompleted: {
                    if (index == 0) {
                        edge = leftMargin == 0 ? -1 : 0
                    } else if (index == (listModel.count-1)) {
                        edge = 1
                    }
                }
            }
        }
    }
}
