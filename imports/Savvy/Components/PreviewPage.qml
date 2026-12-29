import QtQuick 2.0
Rectangle {

    id: preview
    width: parent.width
    height: parent.height

    property string contentUrl: ""

    Text {
        text: "Preview page"
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -50
    }

    Loader {
        source: contentUrl
        width: preview.width
        height: preview.height
    }

    Toolbar {
        id: toolbar
        model: ListModel {
            ListElement { icon: 'back' }
        }
        onClicked: {
            if (selection == 0) { // back button
                openPage("back")
            }
        }
    }

}
