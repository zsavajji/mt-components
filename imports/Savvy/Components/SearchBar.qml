import QtQuick 2.0
import Savvy.Style 1.0 // SavvyStyle: was the root object "savvy"

Item {

    signal searchText( string str )

    width: parent ? parent.width : 320 // was savvy.width
    height: 48

    Image {
        anchors.centerIn: parent
        source: 'images/searchBar.png'
    }

    Item {
        anchors.centerIn: parent
        width: parent.width - 20
        height: 40
        // N9 port: a TextInput with the phone's keyboard, was TextView and Savvy's own keyboard
        TextInput {
            id: txt
            anchors.verticalCenter: parent.verticalCenter
            x: 10
            width: parent.width - 20
            font.family: SavvyStyle.fonts.regular.name
            font.pixelSize: 20
            visible: false
            onTextChanged: searchText( txt.text )
            onActiveFocusChanged: if (!activeFocus && text == "") visible = false
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            x: 10
            text: "Search"
            color: 'grey'
            font.family: SavvyStyle.fonts.regular.name
            font.pixelSize: 20
            visible: !txt.visible
        }

        MouseArea {
            anchors.fill: parent
            enabled: !txt.visible
            onClicked: {
                txt.visible = true
                txt.forceActiveFocus()
                Qt.inputMethod.show()
            }
        }

    }

}
