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

    title: qsTr("Text Input")

    contentTopMargin: 10

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools

    ListModel {
        id: coreModel

        ListElement {
            pagetitle: QT_TR_NOOP("Text Area")
            pagesubtitle: QT_TR_NOOP("multiline text input")
            pagesource: "textinputs/TextAreas.qml"
        }

        ListElement {
            pagetitle: QT_TR_NOOP("Text Field")
            pagesubtitle: QT_TR_NOOP("single line text input")
            pagesource: "textinputs/TextFields.qml"
        }

        ListElement {
            pagetitle: QT_TR_NOOP("Input Hints")
            pagesubtitle: QT_TR_NOOP("text input coercion")
            pagesource: "textinputs/InputHints.qml"
        }

        // N9 port: "Input Panel Attributes" dropped. Its InputPanelAttributes/InputEnterKey came
        // from Mt's C++ plugin and drove Meltemi's own keyboard.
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
