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
    id: container

    toolBar: commonTools
    title: qsTr("Color Picker Item")

    property alias color: colorPicker.color

    Row {
        id: colorRow

        spacing: 5
        height: 35

        Label {
            text: qsTr("Select Color:")
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    ColorPicker {
        id: colorPicker

        anchors.top: colorRow.bottom
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.topMargin: 10
        anchors.leftMargin: 5
        anchors.rightMargin: 5
    }
}
