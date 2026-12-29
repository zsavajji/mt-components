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
    id: root

    Rectangle {
        anchors.fill: parent

        Component.onCompleted: color = Qt.rgba(col(), col(), col(), 1)
        function col() { return (255 - ((pageStack.depth) * 20)) /255 }

        Column {
            spacing: 10
            Text {
                id: statustext
                text: qsTr("Page status: %1").arg(statusString)
            }
            Text {
                id: drillDownLevel
                text: qsTr("Number of pages inside tab: %1").arg(pageStack.depth)
            }
            Text {
                text: qsTr("Moving: %1").arg(tabsPage.moving ? "true" : "false")
            }
            Button {
                checkable: false
                text: qsTr("Add page inside tab")
                onClicked: pageStack.push(Qt.resolvedUrl("TabPage.qml").toString())
            }

            Button {
                checkable: false
                text: qsTr("Add top-level page")
                onClicked: if (tab)
                               tab.tabsPage.pageStack.push(Qt.resolvedUrl("TabBar.qml").toString())
                           else
                               pageStack.push(Qt.resolvedUrl("TabBar.qml").toString())
            }
            Button {
                checkable: false
                text: qsTr("Go to last tab")
                onClicked: tabsPage.currentTabIndex = tabsPage.tabCount - 1
            }
            Button {
                id: iButton
                checkable: true
                text: qsTr("Interactive")
                checked: tabsPage.interactive
                onClicked: { 
                    tabsPage.interactive = checked;
                    checked = Qt.binding(function() { return tabsPage.interactive })
                }
            }
        }
    }

    // N9 port: a called function expression needs parentheses in Qt 5.15
    property string statusString: (function()
    {
        var s
        if (status == PageStatus.Active)
            s = qsTr("Active");
        else if (status == PageStatus.Inactive)
            s = qsTr("Inactive");
        else if (status == PageStatus.Activating)
            s = qsTr("Activating");
        else if (status == PageStatus.Deactivating)
            s = qsTr("Deactivating");
        return s
    })()
}


