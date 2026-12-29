import QtQuick 2.0
import Savvy.Style 1.0 // SavvyStyle: was the root object "savvy"

Rectangle {
    property int minHeight: 48

    property string title: 'No title set'
    property alias filters: filterList.filters
    property string buttonType: ''  //others include... 'plus', 'share'
    property alias options: optionsList.options
    property bool isWhite: true

    property alias filter: filterList.selection
    property int selectionIdx: filterList.selectionIdx

    signal buttonClicked

    id: titleBar

    width: parent.width
    height: minHeight //titleRect.height
    color: isWhite ? '#ffffff' : '#000000'

    Text { // title - only shown when there are no filters
        x: 10
        y: 12
        text: title
        font.family: SavvyStyle.fonts.light.name
        font.pixelSize: 20
        color: SavvyStyle.accentColor // isWhite ? SavvyStyle.accentColor : SavvyStyle.accentColor
        visible: filterList.filters.count == 0
    }

    FilterList {
        id: filterList
        z: 5
        isWhite: titleBar.isWhite
        disable: optionsList.open
    }

    Item { // button
        id: btnGfx
        property color color: btnMouse.pressed ? SavvyStyle.accentColor : isWhite ? '#000000' : '#ffffff'
        width: titleBar.minHeight
        height: width
        anchors.right: parent.right
        anchors.rightMargin: optionsList.visible ? width : 0

        Item { // plus
            width: 16
            height: width
            anchors.centerIn: parent
            Rectangle {
                width: 16
                height: 3
                radius: 1.5
                anchors.centerIn: parent
                color: btnGfx.color
            }
            Rectangle {
                width: 3
                height: 16
                radius: 1.5
                anchors.centerIn: parent
                color: btnGfx.color
            }
            visible: titleBar.buttonType == 'plus'
        }

        Image {
            source: btnMouse.pressed ? 'images/shareBlue.png' : 'images/share.png'
            anchors.centerIn: parent
            visible: titleBar.buttonType == 'share'
        }
        Image {
            source: 'images/starOn.png'
            anchors.centerIn: parent
            visible: titleBar.buttonType == 'starOn'
        }
        Image {
            source: 'images/starOff.png'
            anchors.centerIn: parent
            visible: titleBar.buttonType == 'starOff'
        }

        MouseArea {
            id: btnMouse
            anchors.fill: parent
            onClicked: titleBar.buttonClicked()
            visible: titleBar.buttonType != ''
        }
    }

    OptionList {
        id: optionsList
        anchors.right: parent.right
        isWhite: titleBar.isWhite
        visible: options.count > 0
    }

}
