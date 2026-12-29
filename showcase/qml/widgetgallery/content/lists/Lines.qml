/*******************************************************************************
**
** Copyright © 2011 Nokia Corporation and/or its subsidiary(-ies).
** All rights reserved.
** Contact:  Nokia Corporation (qt-info@nokia.com)
**
** This file is part of Qt Quick components
**
** This software, including documentation, is protected by copyright controlled
** by Nokia Corporation.  All rights reserved.  Copying, including reproducing,
** storing, adapting or translating, any or all of this material requires prior
** written consent of Nokia Corporation.  This material also contains
** confidential information which may not be disclosed to others without the
** prior written consent of Nokia.
**
*******************************************************************************/
import QtQuick 2.0
import QtQuickComponents.Mt 1.0

Page {
    id: corePage

    property int lines: 0
    property string icon: "none"

    contentTopMargin: 10

    title: qsTr("List Items")

    header: Header {
        id: header

        FilterMenu {
            id: filterMenu
            MenuItem { text: "List" }
            MenuItem { text: "Items" }
        }

        ToolIcon { iconId: "add" }
    }

    toolBar: ToolBar {
        BackIcon {}

        optionMenu: OptionMenu {
            MenuItem { text: "Edit" }
            MenuItem { text: "Delete" }
        }
    }

    Component {
        id: listDelegate
        ListItem {
            property int index
            title: lines >= 1 ? qsTr("List Item %1 Title").arg(index) : ""
            text: lines >= 3 ? qsTr("Some text to explain what it's all about") : ""
            subtitle: lines >= 2 ? qsTr("Good titles have subtitles") : ""
            moreText: lines >= 4 ? qsTr("And more text, just in case") : ""
        }
    }

    Component {
        id: listIconDelegate
        ListIconItem {
            property int index
            title: lines >= 1 ? qsTr("List Item %1 Title").arg(index) : ""
            text: lines >= 3 ? qsTr("Some text to explain what it's all about") : ""
            subtitle: lines >= 2 ? qsTr("Good titles have subtitles") : ""
            moreText: lines >= 4 ? qsTr("And more text, just in case") : ""
        }
    }

    Component {
        id: listThumbnailDelegate
        ListThumbnailItem {
            property int index
            title: lines >= 1 ? qsTr("List Item %1 Title").arg(index) : ""
            text: lines >= 3 ? qsTr("Some text to explain what it's all about") : ""
            subtitle: lines >= 2 ? qsTr("Good titles have subtitles") : ""
            moreText: lines >= 4 ? qsTr("And more text, just in case") : ""
        }
    }

    Component {
        id: iconComponent
        Rectangle {
            property int size
            width: size
            height: size
        }
    }

    ListView {
        id: pageListView
        anchors.fill: parent
        delegate: Loader {
            width: pageListView.width
            sourceComponent: icon === "none" ? listDelegate :
                             icon === "icon" ? listIconDelegate : listThumbnailDelegate
            onLoaded: {
                item.index = index
                if (icon !== "none") {
                    var hue = index / 41
                    var color = Qt.hsla(hue, 0.5, 0.5, 1)
                    var size = icon === "icon" ? 32 : 48
                    var radius = icon === "icon" ? 13: 0
                    var prop = icon === "icon" ? "iconItem" : "thumbnailItem"
                    item[prop] = iconComponent.createObject(item, { color: color, size: size, radius: radius })
//                    item.iconSource = Qt.resolvedUrl("../../images/contacts.png").toString()
                }
            }
            Connections {
                target: item
                onPressAndHold: {
                    contextMenu.openAt(item)
                }
            }
        }
        model: 42
    }

    ContextMenu {
        id: contextMenu
        MenuItem { text: qsTr("Enough") }
        MenuItem { text: qsTr("Menu") }
        MenuItem { text: qsTr("Items") }
        MenuItem { text: qsTr("To") }
        MenuItem { text: qsTr("Flick") }
        MenuItem { text: qsTr("And") }
        MenuItem {
            text: qsTr("Click");
            onTriggered: console.log("source item title:"+contextMenu.sourceItem.title);
        }
    }

    ScrollDecorator {
        id: scrollDecorator
        flickableItem: pageListView
    }
}
