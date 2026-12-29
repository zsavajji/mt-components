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
    id: listHeaderPage

    property int lines: 2
    property bool icon: false

    contentTopMargin: 19
    contentLeftMargin: 10
    contentRightMargin: 10

    title: qsTr("Header in List")

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools

    GridView {
        id: gridView
        anchors.fill: parent
        model:  10*10*3

        cellWidth: 27+3
        cellHeight: 27+3

        delegate: Item {
            width: gridView.cellWidth
            height: gridView.cellHeight
            Rectangle {
                anchors.fill: parent
                border.color: "lightgrey"
            }
            Rectangle {
                anchors.fill: parent
                anchors.margins: 3
                color: Qt.hsla(index / gridView.count , 0.5, 0.5, 1)
            }
            MouseArea {
                anchors.fill: parent
                onPressAndHold: contextMenu.openAt(parent)
            }
        }

        header: TestViewHeader { }
    }

    ContextMenu {
        id: contextMenu
        MenuItem { text: qsTr("Enough") }
        MenuItem { text: qsTr("Menu") }
        MenuItem { text: qsTr("Items") }
        MenuItem { text: qsTr("To") }
        MenuItem { text: qsTr("Flick") }
    }

    ScrollDecorator {
        id: scrollDecorator
        flickableItem: gridView
    }
}
