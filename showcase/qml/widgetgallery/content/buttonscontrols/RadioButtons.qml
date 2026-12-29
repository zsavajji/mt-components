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
    id: buttonPage

    title: qsTr("Radio Buttons")

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools

    Flickable {
        anchors.fill: parent
        contentHeight: btncol.height + btncol.anchors.margins * 2
        flickableDirection: Flickable.VerticalFlick

        Column {
            id: btncol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top

            ExclusiveGroup { id: eg }

            ListActionItem {

                width: parent.width
                title: qsTr("RadioButton, unchecked")
                showPressed: false
                onClicked: radioButton1.checked = true
                actionItem: RadioButton {
                    id: radioButton1
                    exclusiveGroup: eg
                }
            }
            ListActionItem {
                width: parent.width
                title: qsTr("RadioButton, checked")
                showPressed: false
                onClicked: radiobutton2.checked = true
                actionItem: RadioButton {
                    id: radiobutton2
                    checked: true
                    exclusiveGroup: eg
                }
            }
            ListActionItem {
                width: parent.width
                enabled: false
                title: qsTr("RadioButton, unchecked, disabled")
                actionItem: RadioButton {}
            }
            ListActionItem {
                width: parent.width
                enabled: false
                title: qsTr("RadioButton, checked, disabled")
                actionItem: RadioButton { checked: true }
            }
        }
    }
}
