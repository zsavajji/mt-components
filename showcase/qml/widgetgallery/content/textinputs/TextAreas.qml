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
    toolBar: commonTools

    title: "TextArea"

    Flickable {
        id: flickable
        contentWidth: contentArea.width; contentHeight: contentArea.height
        anchors.fill: parent

        Item {
            id: contentArea
            height: editorColumn.height
            width: flickable.width

            Column {
                id: editorColumn
                width: parent.width
                spacing: 8
                TextArea {
                    width: parent.width
                    height: 100
                    placeholderText: "Fixed height"
                }
                TextArea {
                    width: parent.width
                    height: implicitHeight < 100 ? 100 : implicitHeight
                    placeholderText: "Minimum height"
                }
            }
        }
    }
}
