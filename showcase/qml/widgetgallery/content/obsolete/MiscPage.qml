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
    id: miscPage
    tools: commonTools
    anchors.leftMargin: 12
    anchors.rightMargin: 12

    Flickable {
        anchors.fill: parent
        contentHeight: contentColumn.height

        Column {
            id: contentColumn
            width: parent.width
            spacing: 15
            Label {
                id: label1
                text: "Busy Indicator"
            }

            Row {
                id: busyIndicatorRow
                spacing: 10

                BusyIndicator {
                    id: indicator1
                    style.size: "small"
                    // hack to work around the lack of inverted busy indicator graphics
                    Rectangle { color: "white"; anchors.fill: parent; z:-1 }
                }
                BusyIndicator {
                    id: indicator2
                    running: indicator1.running
                    // hack to work around the lack of inverted busy indicator graphics
                    Rectangle { color: "white"; anchors.fill: parent; z:-1 }
                }
                BusyIndicator {
                    id: indicator3
                    style.size: "large"
                    running:  indicator1.running
                    // hack to work around the lack of inverted busy indicator graphics
                    Rectangle { color: "white"; anchors.fill: parent; z:-1 }
                }
            }
            Button {
                id: button1
                text: "Toggle running"
                onClicked: indicator1.running = !indicator2.running
            }

            Label {
                id: label2
                text: "Progress Bar"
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
                text: "Toggle indeterminate"
                onClicked: {
                    progressBar.indeterminate = !progressBar.indeterminate;
                    slider1.enabled = !slider1.enabled;
                }
            }
            Label {
                text: "This Slider sets the Progress Bar and the Slider below"
                style.fontPixelSize: 12
            }
            Slider {
                id: slider1
                width: contentColumn.width
                minimumValue: 0
                maximumValue: 100
                stepSize: 1
                valueIndicatorVisible: true
            }

            Label {
                text: "This is the Slider below as mentioned above"
                style.fontPixelSize: 12
            }
            Slider {
                id: slider2
                width: contentColumn.width
                value: slider1.value
                minimumValue: 0
                maximumValue: 100
            }

            Label {
                id: label3
                text: "Scroll Decorator"
            }
            Item {
                width: 250
                height: 150

                Flickable {
                    id: flick
                    anchors.fill: parent
                    contentWidth: 400
                    contentHeight: 400
                    contentX: 70
                    contentY: 120
                    clip: true

                    Rectangle {
                        anchors.fill: parent
                        color: Theme.accentColor
                        Label {
                            text: "Flick me!"
                            anchors.centerIn: parent
                        }
                    }
                }
                Rectangle {
                    id: rect
                    anchors.fill: flick
                    border { width: 1; color: "#000" }
                    color: "transparent"
                }
                ScrollDecorator {
                    id: scrollDecorator
                    flickableItem: flick
                }
            }
        }
    }
}
