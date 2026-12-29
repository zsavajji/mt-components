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

// TODO the flipover effect when a filter is chosen

import QtQuick 2.0

import QtQuickComponents.Mt 1.0

Page {
    title: qsTr("Header Demo")

    toolBar: ToolBar {
        BackIcon {}

        optionMenu: OptionMenu {
            id: bottomOptionMenu
            MenuItem { text: qsTr("Edit") }
            MenuItem { text: qsTr("Delete") }
            MenuItem { text: qsTr("New Folder") }
            MenuItem { text: qsTr("Reply") }
            MenuItem { text: qsTr("Reply to All") }
            MenuItem { text: qsTr("Forward") }
            MenuItem { text: qsTr("View Attachments") }
        }
    }

    header: Header {
        id: header

        /*  The Header is built up left-to-right in general: e.g. if there are
            multiple ToolIcons you should add them in that order.
            Adding the FilterMenu first is not so critical anymore but
            it's nice to do by convention, because it is the leftmost item. */
        FilterMenu {
            id: filterMenu

            MenuItem { text: "Wheat"; property color color: "wheat" }
            MenuItem { text: "Basil"; property color color: "green" }
            MenuItem { text: "Blueberry"; property color color: "blue" }
            MenuItem { text: "Tomato"; property color color: "tomato";
                       onTriggered: appendText("tomato goes splat!") }
            MenuItem { text: "Tangerine"; property color color: "orange" }
            MenuItem { objectName: "shroom"; text: "Mushroom"; property color color: "beige";
                       onClicked: appendText("ah, I see you like mushrooms") }
            MenuItem { text: "Honeydew"; property color color: "honeydew";
                       onTriggered: appendText("doin' the dew") }
            MenuItem { text: "Maltese blue lagoon"; property color color: "#366F70" }

            // pre-select something other than the first item
            Component.onCompleted: {
                // The stealthy way, no "triggered" signal
                lastSelectedItem = children[6]
                // These ways will emit the triggered signal,
                // but NOT the clicked signal.
                filterMenu.selectByProperty("text", "Tomato")
                filterMenu.selectByProperty("objectName", "shroom")
                filterMenu.select(6)
            }
        }

        // If you want to dynamically add a MenuItem with custom properties,
        // you'll have to make a customized MenuItem component
        property Component coloredMenuItem: MenuItem { property color color }

        // When clicked, removes one Aquamarine menu item if it exists
        ToolIcon {
            iconId: "delete"
            onClicked: {
                if (filterMenu.remove("text", "Aquamarine"))
                    appendText(qsTr("removed one Aquamarine filter"));
                else
                    appendText(qsTr("no Aquamarine to remove"));
            }
        }

        // When clicked, adds one Aquamarine menu item
        ToolIcon {
            iconId: "add"
            onClicked: {
                filterMenu.appendComponent(header.coloredMenuItem, {"text": "Aquamarine", "color": "aquamarine"});
                appendText(qsTr("added one Aquamarine filter"));
            }
        }

        OptionMenu {
            MenuItem { text: qsTr("Toggle bottom option menu"); onTriggered: bottomOptionMenu.activator.visible = !bottomOptionMenu.activator.visible }
            MenuItem { text: qsTr("Delete"); onTriggered: appendText( qsTr("you selected %1").arg(text) ) }
            MenuItem { text: qsTr("New Folder"); onTriggered: appendText( qsTr("you selected %1").arg(text) ) }
            MenuItem { text: qsTr("Reply"); onTriggered: appendText( qsTr("you selected ").arg(text) ) }
            MenuItem { text: qsTr("Reply to All"); onTriggered: appendText( qsTr("you selected %1").arg(text) ) }
            MenuItem { text: qsTr("Forward"); onTriggered: appendText( qsTr("you selected %1").arg(text) ) }
            MenuItem { text: qsTr("View Attachments"); onTriggered: appendText( qsTr("you selected %1").arg(text) ) }
        }
    }

    Rectangle {
        radius: 10
        anchors.fill: parent
        anchors.bottomMargin: 10
        color: filterMenu.lastSelectedItem != undefined ? filterMenu.lastSelectedItem.color : "lightgrey"

        Text {
            id: someText
            text: qsTr("This is a single page.\n'" +
                       "'%1' is the title of the tab.\n").arg(header.title)
            anchors.fill: parent
            anchors.margins: 10
        }
    }

    function appendText(text) {
        someText.text = someText.text + (someText.text == "" ? "" : "\n") + text
    }
}
