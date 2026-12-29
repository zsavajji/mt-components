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
import QtQuickComponents.Mt.Theme 1.0

Page {
    id: page
    title: qsTr("Bottom bar")

    toolBar: ToolBar {
        BackIcon {}
    }

    Flickable {
        id: flickable

        anchors.fill: parent
        anchors.leftMargin: -Theme.pageMargin
        anchors.rightMargin: -Theme.pageMargin

        contentHeight: content.height
        flickableDirection: Flickable.VerticalFlick

        Column {
            id: content
            width: flickable.width

            // TABS (WITH BACK)
            ///////////////////
            Column {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: Theme.pageMargin
                anchors.rightMargin: Theme.pageMargin

                Label { text: qsTr("Tabs (with back icon)") }
                Slider {
                    id: tabCountWithBack
                    stepSize: 1
                    minimumValue: 2
                    maximumValue: 4
                    valueIndicatorVisible: true
                }
            }
            ToolBar {
                visible: true
                BackIcon { }
                TabBar {
                    currentIndex: 0
                    TabIcon { iconId: "contacts" }
                    TabIcon { iconId: "social" }
                    TabIcon { iconId: "favorite-off"; visible: tabCountWithBack.value > 2 }
                    TabIcon { iconId: "search"; visible: tabCountWithBack.value > 3 }
                }
            }

            Item {
                width: parent.width
                height: Theme.paddingExtraLarge
            }

            // TABS (NO BACK)
            /////////////////
            Column {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: Theme.pageMargin
                anchors.rightMargin: Theme.pageMargin

                Label { text: qsTr("Tabs (no back icon)") }
                Slider {
                    id: tabCountWithoutBack
                    stepSize: 1
                    minimumValue: 2
                    maximumValue: 5
                    valueIndicatorVisible: true
                }
            }
            ToolBar {
                visible: true
                TabBar {
                    currentIndex: 0
                    TabIcon { iconId: "home" }
                    TabIcon { iconId: "contacts" }
                    TabIcon { iconId: "social"; visible: tabCountWithoutBack.value > 2 }
                    TabIcon { iconId: "favorite-off"; visible: tabCountWithoutBack.value > 3 }
                    TabIcon { iconId: "search"; visible: tabCountWithoutBack.value > 4 }
                }
            }

            Item {
                width: parent.width
                height: Theme.paddingExtraLarge
            }

            // ACTIONS (WITH BACK)
            //////////////////////
            Column {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: Theme.pageMargin
                anchors.rightMargin: Theme.pageMargin

                Label { text: qsTr("Actions (with back icon)") }
                Slider {
                    id: actionCountWithBack
                    stepSize: 1
                    minimumValue: 1
                    maximumValue: 5
                    valueIndicatorVisible: true
                }
            }
            ToolBar {
                visible: true
                BackIcon { }
                ToolIcon { iconId: "contacts"; visible: actionCountWithBack.value > 1 }
                ToolIcon { iconId: "social"; visible: actionCountWithBack.value > 2 }
                ToolIcon { iconId: "favorite-off"; visible: actionCountWithBack.value > 3 }
                ToolIcon { iconId: "search"; visible: actionCountWithBack.value > 4 }
            }

            Item {
                width: parent.width
                height: Theme.paddingExtraLarge
            }

            // ACTIONS (NO BACK)
            ////////////////////
            Column {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: Theme.pageMargin
                anchors.rightMargin: Theme.pageMargin

                Label { text: qsTr("Actions (no back icon)") }
                Slider {
                    id: actionCountWithoutBack
                    stepSize: 1
                    minimumValue: 1
                    maximumValue: 5
                    valueIndicatorVisible: true
                }
            }
            ToolBar {
                visible: true
                ToolIcon { iconId: "home" }
                ToolIcon { iconId: "contacts"; visible: actionCountWithoutBack.value > 1 }
                ToolIcon { iconId: "social"; visible: actionCountWithoutBack.value > 2 }
                ToolIcon { iconId: "favorite-off"; visible: actionCountWithoutBack.value > 3 }
                ToolIcon { iconId: "search"; visible: actionCountWithoutBack.value > 4 }
            }

            Item {
                width: parent.width
                height: Theme.paddingExtraLarge
            }

            // BUTTON PAIR
            //////////////
            Label {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: Theme.pageMargin
                anchors.rightMargin: Theme.pageMargin
                text: qsTr("Button pair")
            }
            ToolBar {
                visible: true
                ToolButtonRow {
                    ToolButton { text: qsTr("Cancel") }
                    ToolButton { text: qsTr("Action") }
                }
            }

            Item {
                width: parent.width
                height: Theme.paddingExtraLarge
            }

            // BUTTON TRIO
            //////////////
            Label {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: Theme.pageMargin
                anchors.rightMargin: Theme.pageMargin
                text: qsTr("Button trio")
            }
            ToolBar {
                visible: true
                ButtonRow {
                    exclusive: false
                    Button { text: qsTr("Cancel") }
                    Button { text: qsTr("Action") }
                    Button { text: qsTr("Action") }
                }
            }

            Item {
                width: parent.width
                height: Theme.paddingExtraLarge
            }
        }
    }
}
