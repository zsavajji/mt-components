/*
    Display a fixed list of the types of keyboard hints we support.
    Emit the "typeChanged" signal when a new hint is selected.  
    We always start with the "normal" keyboard item selected.
 */

import QtQuick 2.0

Rectangle {
    id: container
    signal typeChanged(string type)

    ListModel {
        id: myModel
        ListElement { name: "Normal";    hint: "normal" }
        ListElement { name: "URL";       hint: "url" }
        ListElement { name: "Email";     hint: "email" }
        ListElement { name: "Telephone"; hint: "tel" }
        ListElement { name: "Number";    hint: "num" }
        ListElement { name: "Password";  hint: "password" }
    }

    Component {
        id: myBox
        Item {
            id: box
            width: parent.width
            height: 20

            Text { 
                anchors.centerIn: parent 
                text: name; 
                font.pointSize: 10; 
                color: box.ListView.isCurrentItem ? "red" : "grey"
            }   

            MouseArea {
                anchors.fill: parent
                onClicked: myView.currentIndex = index
            }
        }
    }

    ListView {
        id: myView
        anchors.fill: parent
        delegate: myBox
        model: myModel
        highlight: Rectangle { color: "lightsteelblue"; radius: 5 }
        spacing: 1
        focus: true

        onCurrentIndexChanged: container.typeChanged(myModel.get(currentIndex).hint)
    }
}
