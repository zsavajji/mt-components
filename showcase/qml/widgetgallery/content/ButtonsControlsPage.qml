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

    title: qsTr("Buttons & Controls")

    contentTopMargin: 10

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools

    ListModel {
        id: navigationModel

        ListElement {
            pagetitle: QT_TR_NOOP("Radio Buttons")
            pagesubtitle: QT_TR_NOOP("grouped radio buttons")
            pagesource: "buttonscontrols/RadioButtons.qml"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Buttons")
            pagesubtitle: QT_TR_NOOP("button, button row")
            pagesource: "buttonscontrols/Buttons.qml"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Checkboxes")
            pagesubtitle: QT_TR_NOOP("ungrouped checkboxes")
            pagesource: "buttonscontrols/CheckBoxes.qml"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Switches")
            pagesubtitle: QT_TR_NOOP("switches (sort of like checkboxes)")
            pagesource: "buttonscontrols/Switches.qml"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Progress Bars")
            pagesubtitle: QT_TR_NOOP("progressbar")
            pagesource: "buttonscontrols/ProgressBars.qml"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Slider bars")
            pagesubtitle: QT_TR_NOOP("scrollbar")
            pagesource: "buttonscontrols/Sliders.qml"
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
