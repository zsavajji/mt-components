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
import QtQuickComponents.Mt.Style 1.0
import QtQuickComponents.Mt.Theme 1.0

// TBD: random idea: non-distracting call and msg icons to the bottom left and right?

Item {
    id: pickerGridDelegateRoot
    width: GridView.view.cellWidth; height: GridView.view.cellHeight
    scale: mouseArea.pressed ? 0.95 : 1.0

    property bool showCheckBox

    property alias checkBoxChecked: checkBox.checked

    signal selected(bool state)

    Item {
        id: item
        // 6 pixels margins between elements, assuming three elements per row
        property int col: Math.floor(model.index % 3)
        anchors { fill: parent; leftMargin: col * 2; rightMargin: (2 - col) * 2; topMargin: 6 }
        clip: true

        Rectangle {
            anchors { fill: parent }
            color: Theme.accentColor
            visible: !model.photoUrl

            Column {
                anchors { fill: parent; leftMargin: 6; rightMargin: 6 }
                clip: true
                spacing: -2
                Label {
                    style: LabelStyle {
                        textColor: Theme.backgroundColor
                        fontPixelSize: 20
                        fontWeight: Font.DemiBold
                    }
                    clip: true
                    wrapMode: Text.NoWrap
                    text: model.firstName || ""
                    visible: !!model.firstName
                }
                Label {
                    style: LabelStyle {
                        textColor: Theme.backgroundColor
                        fontPixelSize: 20
                    }
                    clip: true
                    wrapMode: Text.NoWrap
                    text: model.lastName || ""
                    visible: !!model.lastName
                }
            }
        }

        Image {
            anchors.centerIn: parent
            sourceSize.width: parent.width
            fillMode: Image.PreserveAspectCrop
            smooth: true
            asynchronous: true
            source: model.photoUrl || ""
            visible: !!model.photoUrl
        }

        CheckBox {
            id: checkBox
            visible: showCheckBox
            anchors { bottom: parent.bottom; right: parent.right; rightMargin: 2 }
            onClicked: {
                pickerGridDelegateRoot.selected(checkBox.checked)
            }
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        onClicked: {
            checkBoxChecked = !checkBox.checked
            pickerGridDelegateRoot.selected(checkBox.checked)
        }
    }

    // N9 port: dropped a Binding to checkBox.pressed, read-only (ButtonBehavior.pressed)
}
