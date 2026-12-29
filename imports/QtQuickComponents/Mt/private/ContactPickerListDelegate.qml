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

ListThumbnailItem {
    id: pickerListDelegateRoot; objectName: "listThumbnailDelegate"

    signal selected(bool state)

    property alias checkBoxChecked: checkBox.checked
    property bool showCheckBox

    function bold(s) {
        return "<span style=\"font-weight: 400\">" + s + "</span>"
    }

    property variant _initials: model.initials ? model.initials.split("") : null

    title: model.firstName ? bold(model.firstName) + (model.lastName ? " " + model.lastName : "") : model.lastName ? bold(model.lastName) : bold(qsTr("Unknown contact"))

    thumbnailItem: Item {
        width: 48
        height: 48
       // clip: true
        Rectangle {
            anchors.fill: parent
            color: Theme.accentColor
            visible: !model.photoUrl
            Label {
                id: firstInitial
                anchors { bottom: parent.bottom; left: parent.left; leftMargin: 4 }
                text: _initials ? _initials[0] :  ""
                style: LabelStyle {
                    textColor: "white"
                    fontWeight: Font.Normal
                }
                visible: _initials ? true : false
            }
            Label {
                anchors  {bottom: parent.bottom; left: firstInitial.right }
                text: _initials ? _initials.length > 1 ? _initials[1] : false : ""
                style: LabelStyle {
                    textColor: "white"
                }
                visible: _initials ? _initials.length > 1 : false
            }
        }
        Image {
            anchors { centerIn: parent }
            sourceSize.width: parent.width
            fillMode: Image.PreserveAspectCrop
            smooth: true
            asynchronous: true
            source: model.photoUrl || ""
            visible: !!model.photoUrl
        }
    }

    CheckBox {
        id: checkBox
        visible: showCheckBox
        anchors { bottom: parent.bottom; right: parent.right; rightMargin: 2 /* TODO: there should be no need for right margin */ }
        onClicked: {
            pickerListDelegateRoot.selected(checkBox.checked)
        }
    }

    onClicked: {
        checkBoxChecked = !checkBox.checked
        pickerListDelegateRoot.selected(checkBox.checked)
    }

    // N9 port: dropped a Binding to checkBox.pressed, read-only (ButtonBehavior.pressed)
}
