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
    title: qsTr("Time Picker")

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools

    property int rowSpacing: 10

    TimeDisplay {
        id: timeDisplay

        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter

        minutes: timePicker.minutes
        hours: timePicker.hours

        minutesActive: timePicker.minutesPressed
        hoursActive: timePicker.hoursPressed

        hourMode: timePicker.hourMode
    }

    TimePicker {
        id: timePicker

        anchors.top: timeDisplay.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        hourMode: hourModeSwitch.checked ? DateTime.TwelveHours : DateTime.TwentyFourHours
    }


    Flickable {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: timePicker.bottom
        anchors.bottom: parent.bottom

        clip: true
        contentHeight: btncol.height + btncol.anchors.margins * 2
        flickableDirection: Flickable.VerticalFlick


        Column {
            id: btncol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            spacing: 14

            // 12 Hour Mode
            // N9 port: ListActionItems, as Switch.text's deprecation banner asks
            ListActionItem {
                width: parent.width
                title: qsTr("12 hour mode")
                actionItem: Switch {
                    id: hourModeSwitch

                    checked: true
                }
            }

            Row {
                spacing: rowSpacing

                Label {
                    text: qsTr("hh:mm")
                    anchors.verticalCenter: hoursField.verticalCenter
                }

                TextField {
                    id: hoursField

                    anchors.verticalCenter: minutesField.verticalCenter
                    width: 58
                    text: "12"
                    inputMethodHints: Qt.ImhDigitsOnly
                    // Too big range for testing purposes
                    validator: IntValidator { bottom: 0; top: 99 }

                    onActiveFocusChanged: {
                        if (activeFocus)
                            selectAll();
                    }
                }

                TextField {
                    id: minutesField

                    anchors.verticalCenter: setTimeButton.verticalCenter
                    width: 58
                    text: "30"
                    inputMethodHints: Qt.ImhDigitsOnly
                    // Too big range for testing purposes
                    validator: IntValidator { bottom: 0; top: 99 }

                    onActiveFocusChanged: {
                        if (activeFocus)
                            selectAll();
                    }
                }

                Button {
                    id: setTimeButton

                    text: qsTr("Set")
                    width: 90
                    onClicked: {
                        timePicker.hours = parseInt(hoursField.text)
                        timePicker.minutes = parseInt(minutesField.text)
                    }
                }
            }
        }
    }
}
