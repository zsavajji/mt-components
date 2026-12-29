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

    title: qsTr("Buttons")

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools

    Flickable {
        anchors.fill: parent
        contentHeight: column.height + buttonPage.anchors.margins * 2
        flickableDirection: Flickable.VerticalFlick

        Column {
            id: column
            spacing: 11
            anchors.horizontalCenter: parent.horizontalCenter

            property int buttonWidth: largeButton.checked ? largeButton.style.buttonWidthLarge :
                                      mediumButton.checked ? mediumButton.style.buttonWidthMedium :
                                      smallButton.style.buttonWidthSmall
            Behavior on buttonWidth {
                NumberAnimation {
                    duration: 100
                    easing.type: Easing.OutCubic
                }
            }

            Column {
                spacing: 11
                anchors.horizontalCenter: parent.horizontalCenter
                enabled: enabler.checked

                Button {
                    text: textButton.checked ? qsTr("normal") : ""
                    onClicked: { return console.log(text+" clicked") }
                    width: column.buttonWidth
                    iconSource: iconButton.checked ? "../../images/button-icon.png" : ""
                }
                Button {
                    text: textButton.checked ? qsTr("highlighted") : ""
                    highlighted: true
                    onClicked: { return console.log(text+" clicked") }
                    width: column.buttonWidth
                    iconSource: iconButton.checked ? "../../images/button-icon.png" : ""
                }
                Button {
                    text: textButton.checked ? qsTr("selected") : ""
                    checked: true
                    onClicked: { return console.log(text+" clicked") }
                    width: column.buttonWidth
                    iconSource: iconButton.checked ? "../../images/button-icon.png" : ""
                }
                Button {
                    text: textButton.checked ? qsTr("disabled") : ""
                    enabled: false
                    width: column.buttonWidth
                    iconSource: iconButton.checked ? "../../images/button-icon.png" : ""
                }
            }

            ButtonRow {
                Button { id: largeButton; text: qsTr("large") }
                Button { id: mediumButton; text: qsTr("medium"); checked: true }
                Button { id: smallButton; text: qsTr("small") }
            }

            ButtonRow {
                exclusive: false
                Button { id: textButton; text: qsTr("text"); checkable: true; checked: true }
                Button { id: iconButton; text: qsTr("icon"); checkable: true; checked: false }
            }

            ButtonRow {
                Button { id: enabler; text: qsTr("enabled"); checked: true; highlighted: true }
                Button { text: qsTr("disabled") }
            }
        }
    }
}
