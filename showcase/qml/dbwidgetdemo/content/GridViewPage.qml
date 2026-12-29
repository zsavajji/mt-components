import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import com.nokia.widgets 1.0

Page {
    id: gridViewPage

    title: "GridView"

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools // N9 port: tools, which Mt's Page ignores

    anchors { margins: 8 }

    WidgetGridView {
        id: widgetGridView
        width: parent.width
        height: parent.height
        model: objectsListModel
    }

    ScrollDecorator {
        flickableItem: widgetGridView
    }

}
