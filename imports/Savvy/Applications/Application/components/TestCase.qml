import QtQuick 1.0
import '../'

Rectangle {
    width: 320
    height: 480
    color: 'lightgrey'

    ListView {
        id: list
        y: 50
        width: parent.width
        height: parent.height - 50

        //        boundsBehavior: Flickable.DragOverBounds

        model: ListModel { ListElement {} ListElement {} ListElement {} ListElement {} ListElement {} ListElement {} ListElement {} ListElement {} ListElement {} ListElement {} }

        header: Item { width: 100; height: list.flicking ? 0 : 48 }

        contentY: 48

        delegate: Item {
            width: parent.width
            height: 80
            Rectangle {
                anchors.fill: parent
                anchors.margins: 1
                color: 'white'
            }
            Column {
                x: 6
                y: 4
                spacing: 2
            Text {
                text: "Stephen Sinclair"
                font.bold: true
            }
            Text {
                text: "Re: Next week's meeting"
            }
            Text {
                text: "At 3pm? If you're busy, dont' worry, we could..."
            }
            Text {
                text: "12:34"
            }
        }

        }
    }

    TitleBar {
        id: title
        y: Math.max(0, -list.contentY+48)

//        Rectangle {
//            width: 50
//            height: 50
//            color: list.flicking ? 'red' : 'green'
//        }
    }

    Rectangle {
        id: bottomBar
        width: 320
        height: 48
        anchors.bottom: parent.bottom
        color: 'lightgrey'

        Repeater {
            model: 5
            Rectangle {
                width: 20
                height: 20
                color: 'black'
                x: 22 + (index * (256 / (5-1)))
                anchors.verticalCenter: parent.verticalCenter
            }
        }

    }

}



//Rectangle {

//    id: main
//    width: 320
//    height: 480


//    property int minHeight: 48

//    function addItem(obj) {
//        var component = Qt.createComponent(obj);
//        if (component.status == Component.Ready) {
//            var sprite = component.createObject(container);

//            switch (obj) {
//            case "Button.qml":
//                break
//            case "FilterList.qml":
//                sprite.openWidth = 320
//                sprite.alignLeft = true
//                break
//            }
//        }
//    }

//    Row {
//        Rectangle {
//            width: 30
//            height: 30
//            color: 'red'
//            MouseArea {
//                anchors.fill: parent
//                onClicked: main.addItem("Button.qml")
//            }
//        }
//        Rectangle {
//            width: 30
//            height: 30
//            color: 'blue'
//            MouseArea {
//                anchors.fill: parent
//                onClicked: main.addItem("FilterList.qml")
//            }
//        }
//        Rectangle {
//            width: 30
//            height: 30
//            color: 'green'
//            MouseArea {
//                anchors.fill: parent
//                onClicked: main.addItem("OptionsList.qml")
//            }
//        }
//    }

//    Rectangle {
//        id: rect
//        width: 320
//        height: container.height
//        color: '#b4bed7'

//        y: 100

//        // make a item draggable with clickable children

//        MouseArea {
//            drag.target: rect
//            drag.axis: Drag.YAxis
//            drag.minimumY: 0
//            drag.maximumY: 300
//            drag.filterChildren: true
//            anchors.fill: rect

//            Row {
//                id: container
//                width: parent.width
//                height: minHeight
//            }
//            Rectangle {
//                width: 320
//                height: 20
//                anchors.top: container.bottom
//                color: 'green'
//            }

//        }
//    }

//}
