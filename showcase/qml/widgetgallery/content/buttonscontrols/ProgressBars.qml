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

    title: qsTr("Progress Bars")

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
                text: qsTr("Progress Bar")
            }
            ProgressBar {
                id: progressBar
                width: contentColumn.width
                value: slider1.value
                maximumValue: slider1.maximumValue
                minimumValue: slider1.minimumValue
            }
            Button {
                id: button2
                text: qsTr("Toggle indeterminate")
                onClicked: {
                    progressBar.indeterminate = !progressBar.indeterminate;
                    slider1.enabled = !slider1.enabled;
                }
            }
            Label {
                text: qsTr("This Slider sets the Progress Bar")
                style.fontPixelSize: 12
            }
            Slider {
                id: slider1
                width: contentColumn.width
                minimumValue: 0
                maximumValue: 100
                stepSize: 1
                valueIndicatorVisible: true
                value: 50
            }
            Button {
                id: button3
                checkable: true
                text: qsTr("%1 Midway Progress Bar").arg(!checked ? qsTr("Enable") : qsTr("Disable"))
            }
            ProgressBar {
                enabled: button3.checked
                width: contentColumn.width
                value: 0.5
            }
        }
    }
}
