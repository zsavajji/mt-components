import QtQuick 2.0
import Savvy.Style 1.0 // SavvyStyle: was the root object "savvy"

Rectangle {
    id: toolbar

    /*----------------------------------------------------------------------------*/

    signal clicked()

    property int selection : -1

    /*-----------------------------------------------------------------------------*/

    property bool darkBg: false
    property bool showShadow: true
    property real content_opacity: 1
    property alias repeater: repeater
    property alias model: repeater.model

    /*-----------------------------------------------------------------------------*/

    width: parent ? parent.width : 320 // was savvy.width
    height: 48
    color: darkBg ? '#000000' : 'lightgrey'
    anchors.bottom: parent.bottom

    /*-----------------------------------------------------------------------------*/

    Row {
        height: parent.height
        spacing: repeater.model.count == 2 ? (toolbar.width - 132) : 0
        Repeater {
            id: repeater
            Rectangle {
                opacity: toolbar.content_opacity
                height: parent.height
                width: {
                    if (index == 0 || index == repeater.model.count - 1) {
                        return 66
                    } else {
                        return Math.ceil(((toolbar.width - 132) / (repeater.model.count - 2)))
                    }
                }
                color: ma.pressed ? 'grey' : 'transparent'

                Image {
                    source: 'images/toolbar/' + (toolbar.darkBg ? 'white/' : 'black/') + icon + '.png'
                    anchors.centerIn: parent
                }

                MouseArea {
                    id: ma
                    anchors.fill: parent
                    onClicked: {
                        toolbar.selection = index
                        toolbar.clicked()
                    }
                }
            }
        }
    }

    Image {
        source: 'images/bleed_up.png'
        anchors.bottom: toolbar.top
        visible: showShadow
    }

}
