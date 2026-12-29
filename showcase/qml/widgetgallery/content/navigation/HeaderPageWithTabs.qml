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

TabsPage {
    id: tabbarPage
    title: qsTr("Tabs Demo")

    toolBar: ToolBar {
        BackIcon {}
        TabBar {
            tabsPage: tabbarPage
            TabIcon {
                iconId: "home"
            }
            TabIcon {
                iconId: "contacts"
            }
            TabIcon {
                iconId: "dialer"
            }
        }

        optionMenu: OptionMenu {
            MenuItem { text: qsTr("Edit") }
            MenuItem { text: qsTr("Delete") }
            MenuItem { text: qsTr("New Folder") }
            MenuItem { text: qsTr("Reply") }
            MenuItem { text: qsTr("Reply to All") }
            MenuItem { text: qsTr("Forward") }
            MenuItem { text: qsTr("View Attachments") }
        }
    }

    Tab { initialPage: tabComponent1 }
    Tab {
        initialPage: tabComponent2
        onLoadedChanged: if (loaded) currentPage.index = 2
    }
    Tab { initialPage: Qt.resolvedUrl("Dialler.qml").toString() }

    Component {
        id: tabComponent1
        Page {
            header: Header {
                id: header
                title: qsTr("Home Tab")

                /* The FilterMenu must be the first child of the Header, because it is opaque
                    and you don't want to obscure the other Header items. */
                FilterMenu {
                    id: filterMenu

                    MenuItem { text: "Wheat"; property color color: "wheat" }
                    MenuItem { text: "Basil"; property color color: "green" }
                    MenuItem { text: "Blueberry"; property color color: "blue" }
                    MenuItem { text: "Tomato"; property color color: "tomato" }
                    MenuItem { text: "Tangerine"; property color color: "orange" }
                    MenuItem { text: "Mushroom"; property color color: "beige" }
                    MenuItem { text: "Honeydew"; property color color: "honeydew" }

                    // pre-select something other than the first item
                    Component.onCompleted: lastSelectedItem = children[6]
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
                    MenuItem { text: qsTr("Edit"); onTriggered: appendText( qsTr("you selected %1").arg(text) ) }
                    MenuItem { text: qsTr("Delete"); onTriggered: appendText( qsTr("you selected %1").arg(text) ) }
                    MenuItem { text: qsTr("New Folder"); onTriggered: appendText( qsTr("you selected %1").arg(text) ) }
                    MenuItem { text: qsTr("Reply"); onTriggered: appendText( qsTr("you selected %1").arg(text) ) }
                    MenuItem { text: qsTr("Reply to All"); onTriggered: appendText( qsTr("you selected %1").arg(text) ) }
                    MenuItem { text: qsTr("Forward"); onTriggered: appendText( qsTr("you selected %1").arg(text) ) }
                    MenuItem { text: qsTr("View Attachments"); onTriggered: appendText( qsTr("you selected %1").arg(text) ) }
                }
            }

            Rectangle {
                radius: 10
                anchors.fill: parent
                color: filterMenu.lastSelectedItem != undefined ? filterMenu.lastSelectedItem.color : "lightgrey"

                Text {
                    id: someText
                    text: qsTr("This is a single page.\n" +
                               "'%1' is the title of the tab.\n").arg(header.title)
                    anchors.fill: parent
                    anchors.margins: 10
                }
            }

            function appendText(text) {
                someText.text = someText.text + (someText.text == "" ? "" : "\n") + text
            }
        }
    }

    Component {
        id: tabComponent2
        Rectangle {
            anchors.fill: parent
            property int index: 0

            Column {
                width: parent.width
                anchors.horizontalCenter:parent.horizontalCenter
                spacing: 10

                Header {
                    id: header

                    /* This example demonstrates that if there is no FilterMenu, the Header
                        will show the "title" in its place; and that if the title text is too long,
                        it will be elided. */
                    title: qsTr("The talkative Social Tab")

                    ToolIcon {
                        iconId: "add"
                    }

                    OptionMenu {
                        MenuItem { text: qsTr("Edit") }
                        MenuItem { text: qsTr("Delete") }
                        MenuItem { text: qsTr("New Folder") }
                    }
                }

                Text {
                    text: qsTr("This is the page for tab: %1.\n" +
                               + "'%2' is the title of the tab.\nThere is no filter menu on this tab.").arg(index).arg(header.title)
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }
    }
}
