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

    title: qsTr("Core Chrome and UI")

    contentTopMargin: 10

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools

    ListModel {
        id: coreModel

        ListElement {
            pagetitle: QT_TR_NOOP("Scroll Bars")
            pagesubtitle: QT_TR_NOOP("navigate surfaces larger than the screen")
            pagesource: "core/ScrollPage.qml"
        }

        ListElement {
            pagetitle: QT_TR_NOOP("Body text and links")
            pagesubtitle: QT_TR_NOOP("text display")
            pagesource: "core/TextPage.qml"
        }

        ListElement {
            pagetitle: QT_TR_NOOP("Dialogs")
            pagesubtitle: QT_TR_NOOP("blocking information and query")
            pagesource: "core/Dialogs.qml"
        }

        ListElement {
            pagetitle: QT_TR_NOOP("Theme")
            pagesubtitle: QT_TR_NOOP("dark/light and accent color")
            pagesource: "core/Theme.qml"
        }

        ListElement {
            pagetitle: QT_TR_NOOP("Chrome")
            pagesubtitle: QT_TR_NOOP("StatusBar and ToolBar visibility")
            pagesource: "core/ChromePage.qml"
        }

        ListElement {
            pagetitle: QT_TR_NOOP("Debug")
            pagesubtitle: QT_TR_NOOP("FPS counter, Debug Rect")
            pagesource: "core/DebugPage.qml"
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
        model: coreModel
    }

}
