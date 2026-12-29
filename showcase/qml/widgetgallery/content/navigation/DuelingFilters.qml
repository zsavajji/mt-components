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

    header: Header {
        id: header
        anchors.top: parent.top

        // This FilterMenu has no ListModel, but you could still
        // add and remove items with the append() and remove() functions
        FilterMenu {
            id: filterMenu

            MenuItem { text: "Gmail" }
            MenuItem { text: "Work email and calendar" }
            MenuItem { text: "Hotmail" }
            MenuItem { text: "Yahoo" }
            MenuItem { text: "Yandex" }
            MenuItem { text: "AIM" }
            MenuItem { text: "Zoho" }
            MenuItem { text: "Inbox.com" }
        }

        ListModel {
            id: folderMenuModel

            ListElement { name: "Inbox" }
            ListElement { name: "Draughts" }
            ListElement { name: "Outbox" }
            ListElement { name: "Sent" }
            ListElement { name: "Deleted" }
            ListElement { name: "Important mail from colleagues" }
        }

        // This FilterMenu has a ListModel, which is not normally necessary,
        // but so far is the usual pattern when the menu items must
        // come from a C++-based model.
        FilterMenu {
            id: secondFilterMenu

            Repeater {
                model: folderMenuModel
                MenuItem { text: name }
            }
        }
    }

    toolBar: ToolBar {
        BackIcon {}

        optionMenu: OptionMenu {
            MenuItem { text: qsTr("Add spam folder"); onTriggered: folderMenuModel.append({"name": qsTr("Spam")}) }
            MenuItem { text: qsTr("Remove first folder"); onTriggered: folderMenuModel.remove(0) }
            MenuItem { text: qsTr("Remove last folder"); onTriggered: folderMenuModel.remove(folderMenuModel.count - 1) }
        }
    }

    Rectangle {
        anchors.fill: parent
        anchors.bottomMargin: 10
        color: "grey"
        Rectangle {
            color: "steelblue"
            width:  parent.width
            height: 10
            Text {
                anchors.centerIn: parent
                text: qsTr("top margin debug rect")
            }
        }
    }
}
