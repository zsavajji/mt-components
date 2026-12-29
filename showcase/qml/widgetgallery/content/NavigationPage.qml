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

    title: qsTr("Navigation")

    contentTopMargin: 10

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools

    ListModel {
        id: navigationModel

        ListElement {
            pagetitle:QT_TR_NOOP("Bottom Bars")
            pagesubtitle: QT_TR_NOOP("bottom bar variations")
            pagesource:"navigation/BottomBar.qml"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Header, Filters and Options")
            pagesubtitle: QT_TR_NOOP("titlebar menus and actions")
            pagesource: "navigation/HeaderPage.qml"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Header with Tabs")
            pagesubtitle: QT_TR_NOOP("menus and actions within tabs")
            pagesource: "navigation/HeaderPageWithTabs.qml"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Dual Filters")
            pagesubtitle: QT_TR_NOOP("titlebar with dual filters")
            pagesource: "navigation/DuelingFilters.qml"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Tab Bar for Categories")
            pagesubtitle: QT_TR_NOOP("toolbar with tabs")
            pagesource: "navigation/TabBar.qml"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Search and Update")
            pagesubtitle: QT_TR_NOOP("on ListView")
            pagesource: "navigation/SearchUpdateListViewPage.qml"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Search and Update")
            pagesubtitle: QT_TR_NOOP("on GridView")
            pagesource: "navigation/SearchUpdateGridViewPage.qml"
        }
    }

    ListView {
        id: pageListView
        anchors.fill: parent
        delegate: ListItem {
            id: pageItem
            title: qsTr(pagetitle)
            subtitle: qsTr(pagesubtitle)
            onClicked: {
                pageStack.push(Qt.resolvedUrl(pagesource).toString())
            }
        }
        model: navigationModel
    }
}
