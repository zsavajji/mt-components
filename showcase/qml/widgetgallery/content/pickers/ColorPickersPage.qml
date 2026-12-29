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
    id: colorPickers
    toolBar: commonTools
    title: "Color pickers"

    Row {
        id: colorPickerPageResultsRow

        spacing: 5
        height: 35
        width: parent.width

        Button {
            id: colorPickerPageButton
            width: 0.75 * parent.width
            anchors.verticalCenter: parent.verticalCenter
            text: qsTr("Color picker page")
            onClicked: pageStack.push(colorPickerPage);
        }
        Rectangle {
            id: colorPickerPageResult
            width: height
            height: parent.height
            color: colorPickerPage.color ? colorPickerPage.color : "black"
        }
    }

    Row {
        id: colorPickerItemResultsRow
        anchors.top: colorPickerPageResultsRow.bottom
        anchors.topMargin: 10

        spacing: 5
        height: 35
        width: parent.width

        Button {
            id: colorPickerItemButton
            width: 0.75 * parent.width
            anchors.verticalCenter: parent.verticalCenter
            text: qsTr("Color picker item")
            onClicked: pageStack.push(colorPickerItem);
        }
        Rectangle {
            id: colorPickerItemResult
            width: height
            height: parent.height
            color: colorPickerItem.color ? colorPickerItem.color : "black"
        }
    }

    ColorPickerPage {
        id: colorPickerPage
        titleText: qsTr("Select Color")
        acceptButtonText: qsTr("Accept")
        rejectButtonText: qsTr("Reject")
    }

    ColorPickerItem {
        id: colorPickerItem
    }
}
