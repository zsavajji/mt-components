import QtQuick 2.0
import Savvy.Style 1.0 // SavvyStyle: was the root object "savvy"

Item {

    property bool sqrTop: false
    property bool sqrBottom: false

    property string title: "Title"
    property string sub: "sub"
    property string icon: ''

    property bool raised: true

    Behavior on height {
            NumberAnimation { duration: 50 }
    }

    visible : height > 0

    BorderImage {
        source: 'images/panel.png'
        border.left: 18
        border.right: 18
        border.top: 18
        border.bottom: 18

        transformOrigin: Item.Center
        rotation: raised ? 180 : 0

        anchors.fill: parent

        // CAUTION THESE MAY BE INCORRECT !
        // need to account for raised = true?
        anchors.topMargin: sqrTop ? 1 : 0
        anchors.bottomMargin: sqrBottom ? 1 : 0

        Rectangle { // add squqre corner if needed
            width: parent.width
            height: sqrTop && sqrBottom ? parent.height : parent.height / 2
            y: raised ? sqrTop ? height : 0 : sqrTop ? 0 : height // sorry
            visible: sqrTop || sqrBottom
            color: 'white'
        }
    }

    Image {
        x: 12
        source: icon
        anchors.verticalCenter: parent.verticalCenter
    }

    Column {
        x: icon == '' ? 12 : 60

        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: 2
        Text {
            text: title
            font.family: SavvyStyle.fonts.bold.name
            font.pixelSize: 14
            color: "#a8a8a8"
        }
        Text {
            text: sub
            font.family: SavvyStyle.fonts.light.name
            font.pixelSize: 18
            color: "#000000"
        }
    }

}
