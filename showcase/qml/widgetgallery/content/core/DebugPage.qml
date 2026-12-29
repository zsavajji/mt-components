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
import QtQuickComponents.Mt.Theme 1.0

Page {
    id: buttonPage

    title: qsTr("Debug")

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools

    Flickable {
        anchors.fill: parent
        contentHeight: btncol.height + buttonPage.anchors.margins * 2
        flickableDirection: Flickable.VerticalFlick

        Column {
            id: btncol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            spacing: 22

            ListActionItem {

                width: parent.width
                title: qsTr("FPS counter")
                showPressed: false
                onClicked: fpsCheckBox.checked = !fpsCheckBox.checked
                actionItem: CheckBox {
                    id: fpsCheckBox
                    checked: app.showFpsCounter
                    onCheckedChanged: { app.showFpsCounter = checked }
                }
            }

            ListActionItem {

                width: parent.width
                title: qsTr("Debug Rectangle")
                showPressed: false
                onClicked: debugCheckBox.checked = !debugCheckBox.checked
                actionItem: CheckBox {
                    id: debugCheckBox
                    checked: Theme.__showDebugRect
                    onCheckedChanged: { Theme.__showDebugRect = checked }
                }
            }
        }
    }
}
