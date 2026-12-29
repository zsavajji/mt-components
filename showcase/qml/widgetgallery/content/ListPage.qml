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

    title: qsTr("List Items")

    // 14 + 8 (from list header margin) = 22
    contentTopMargin: 14

    property string pagesource: "lists/Lines.qml"


    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools

    ListModel {
        id: listModel

        ListElement {
            pagetitle: QT_TR_NOOP("One Line, No Icon")
            pagesubtitle: QT_TR_NOOP("One title line")
            lines: 1; icon: "none"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Two Lines, No Icon")
            pagesubtitle: QT_TR_NOOP("Title and subtitle")
            lines: 2; icon: "none"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Three Lines, No Icon")
            pagesubtitle: QT_TR_NOOP("Title, subtitle, and one text line")
            lines: 3; icon: "none"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Four Lines, Still No Icon")
            pagesubtitle: QT_TR_NOOP("Title, subtitle, and two text lines")
            lines: 4; icon: "none"
        }
        ListElement {
            pagetitle: QT_TR_NOOP("One Line + Icon")
            pagesubtitle: QT_TR_NOOP("Icon and One title line")
            lines: 1; icon: QT_TR_NOOP("icon")
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Two Lines + Icon")
            pagesubtitle: QT_TR_NOOP("Icon and Two title lines")
            lines: 2; icon: QT_TR_NOOP("icon")
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Three Lines + Icon")
            pagesubtitle: QT_TR_NOOP("Icon and Three title lines")
            lines: 3; icon: QT_TR_NOOP("icon")
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Four Lines + Icon")
            pagesubtitle: QT_TR_NOOP("Icon and Four title lines")
            lines: 4; icon: QT_TR_NOOP("icon")
        }
        ListElement {
            pagetitle: QT_TR_NOOP("One Line + Thumbnail")
            pagesubtitle: QT_TR_NOOP("Thumbnail and One title line")
            lines: 1; icon: QT_TR_NOOP("thumbnail")
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Two Lines + Thumbnail")
            pagesubtitle: QT_TR_NOOP("Thumbnail and Two title lines")
            lines: 2; icon: QT_TR_NOOP("thumbnail")
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Three Lines + Thumbnail")
            pagesubtitle: QT_TR_NOOP("Thumbnail and Three title lines")
            lines: 3; icon: QT_TR_NOOP("thumbnail")
        }
        ListElement {
            pagetitle: QT_TR_NOOP("Four Lines + Thumbnail")
            pagesubtitle: QT_TR_NOOP("Thumbnail and Four title lines")
            lines: 4; icon: QT_TR_NOOP("thumbnail")
        }
    }

    ListView {
        id: pageListView
        anchors.fill: parent
        delegate: ListItem {
            id: pageItem
            title: qsTr(pagetitle)
            onClicked: {
                pageStack.push(Qt.resolvedUrl(pagesource).toString(), { lines: lines, icon: icon })
            }
        }
        model: listModel
        section {
            //: used in a list for section groups, passed to the group title - for instance 'With icon'
            property: "icon"
            delegate: ListSectionItem {
                text: (section === "none") ? qsTr("Plain Text")
                                             //: uses a group name as argument, for section group title - for instance 'With icon'
                                           : (qsTr("With %1").arg(qsTr(section))) }
        }
    }

    ScrollDecorator {
        flickableItem: pageListView
    }
}
