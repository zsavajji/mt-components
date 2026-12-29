import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import Qt.labs.folderlistmodel 1.0
import "content/GeneratorUtil.js" as GENERATOR
import "content/utils.js" as JS
import "content/SampleDb.js" as SampleDb

// N9 port: a Page of the showcase, was the app's ApplicationWindow. It still provides what
// the demo pages and the widgets look up by name: jsondb, objectsListModel, imageLoader (and
// the gallery provides app and commonTools). Its pages are pushed as Components made here,
// so their lookups reach this page.
Page {
    id: pageList

    title: "Db Widget Demo"

    // N9 port: answers from content/SampleDb.js, was QtAddOn.JsonDb's JsonDb
    QtObject {
        id: jsondb
        function find(options, success, failure) { success(SampleDb.query(options.query, options.limit)) }
        function query(q, success, failure) { success(SampleDb.query(q)) }
    }

    toolBar: commonTools

    ListModel {
        id: objectsListModel
    }

    Component {
        id: imageLoader
        Image { visible: false }
    }

    Component.onCompleted: {
        GENERATOR._generateContent(objectsListModel)
    }

    // TODO These should be the default/universal values
    contentLeftMargin: 12 // N9 port: anchors.leftMargin, which Mt's Page says it ignores
    contentRightMargin: 12

    FolderListModel {
        id: pageModel
        nameFilters: ["*.qml"]
        showDirs: false
        folder: "content"
    }

    ListView {
        id: pageListView
        anchors.fill: parent

        delegate: ListItem {
            id: pageItem
            title: JS.cleanFileName(fileName)
            subtitle: fileName
            onClicked: {
                pageStack.push(Qt.createComponent(Qt.resolvedUrl(filePath)))
            }
        }
        section.property: "fileName"
        section.criteria: ViewSection.FirstCharacter
        section.delegate: ListSectionItem { }

        model: pageModel
    }
}
