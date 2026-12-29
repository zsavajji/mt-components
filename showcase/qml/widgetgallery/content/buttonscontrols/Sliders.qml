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

    title: qsTr("Sliders")

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools

    Flickable {
        anchors.fill: parent

        contentHeight: contentColumn.height + buttonPage.anchors.margins * 2
        flickableDirection: Flickable.VerticalFlick

        Column {
            id: contentColumn
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            spacing: 11

            Label {
                id: label2
                text: qsTr("Slider")
            }

            Label {
                text: qsTr("This Slider sets the Slider below")
                style.fontPixelSize: 12
            }
            Slider {
                width: parent.width
                id: slider1
                minimumValue: 0
                maximumValue: 100
                stepSize: 1
                valueIndicatorVisible: true
            }

            Label {
                text: qsTr("This is the Slider below as mentioned above")
                style.fontPixelSize: 12
            }
            Slider {
                width: parent.width
                id: slider2
                value: slider1.value
                minimumValue: 0
                maximumValue: 100
            }

            Button {
                id: button3
                checkable: true
                text: qsTr("%1 Slider").arg(!checked ? "Enable" : "Disable")
            }
            Slider {
                width: parent.width
                id: slider3
                enabled: button3.checked
                value: 0.5
                minimumValue: 0
                maximumValue: 1
            }
        }
    }
}
