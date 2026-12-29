import QtQuick 1.0
import '../'

Item {

    id: facet
    width: parent.width
    height: parent.height

    property ListModel listModel: ListModel { ListElement {} }
    property Component listItem: Component {
        Item {
            width: parent.width
            height: 80
            Rectangle {
                anchors.fill: parent
                anchors.bottomMargin: 2
                color: 'white'
            }
        }
    }

    ListView {
        id: list
        y: title.height
        width: parent.width
        height: parent.height - (title.minHeight) //+ bottomBar.height)

        model: listModel
        header: Item { width: 100; height: list.flicking ? 0 : 48 }
        delegate: facet.listItem
        //        boundsBehavior: Flickable.DragOverBounds

        //        contentY: 48
        Component.onCompleted: list.contentY = 48
    }

    TitleBar {
        id: title
        y: Math.max(0, -list.contentY+48)
    }

}
