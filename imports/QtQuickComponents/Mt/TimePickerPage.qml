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
import "private" // PickerPage

/*!
    \qmlclass TimePickerPage
    \inherits Page
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup pickers
    \since 1.0

    \brief Shows the time picker page.

    \section1 Showing a Time Picker Page

    The code snippet below illustrates how to create a TimePickerPage.

    \sa Page

    \qml
    PageStack {
        id: pageStack
        Page {
            id: firstPage
            Button {
                id: timeButton
                text: "Select time"
                onClicked: pageStack.push(timePickerPage)
            }
        }

        TimePickerPage {
            id: timePickerPage
            titleText: "Select time"

            acceptButtonText: "Ok"
            rejectButtonText: "Cancel"

            onAccepted: {
                timeButton.text = hours + ":" + minutes
            }
        }

        Component.onCompleted: pageStack.push(firstPage)
    }
    \endqml
*/
PickerPage {

    id: root

    /*! \qmlproperty int QtQuickComponents.Mt1.0::TimePickerPage::hours

        The selected hours. The default value is \c 9.
    */
    property int hours

    /*! \qmlproperty int QtQuickComponents.Mt1.0::TimePickerPage::minutes

        The selected minutes. The default value is \c 0.
    */
    property int minutes

    /*! \qmlproperty enum QtQuickComponents.Mt1.0::TimePickerPage::hourMode

        Sets the TimePicker to show time in either 24-hour or 12-hour clock
        format. The valid values are \c DateTime.TwentyFourHours and \c
        DateTime.TwelveHours. The default value is the 12-hour time format.
    */
    property alias hourMode: timePicker.hourMode


    Text {
        id: hoursText
        anchors.right: colonText.left
        anchors.baseline: parent.top
        anchors.baselineOffset:  root.style.titleBaselineOffset

        font.family: Theme.fontFamilyLight
        font.pixelSize: Theme.fontSizeExtraLarge

        color: timePicker.hoursPressed ? Theme.accentColor : Theme.foregroundColor

        text: {
            if (timePicker.hourMode == DateTime.TwelveHours && timePicker.hours > 12)
                return timePicker.hours - 12;
            else if (timePicker.hourMode == DateTime.TwelveHours && timePicker.hours == 0)
                return timePicker.hours + 12;
            return timePicker.hours;
        }
    }

    Text {
        id: colonText

        anchors.right: minutesText.left
        anchors.baseline: parent.top
        anchors.baselineOffset:  root.style.titleBaselineOffset

        font.family: Theme.fontFamilyLight
        font.pixelSize: Theme.fontSizeExtraLarge

        color: Theme.foregroundColor

        text: ":"
    }

    Text {
        id: minutesText
        anchors.right: ampmText.left
        anchors.baseline: parent.top
        anchors.baselineOffset:  root.style.titleBaselineOffset

        font.family: Theme.fontFamilyLight
        font.pixelSize: Theme.fontSizeExtraLarge

        color: timePicker.minutesPressed ? Theme.accentColor : Theme.foregroundColor

        text: (timePicker.minutes < 10 ? "0" : "") + timePicker.minutes
    }

    Text {
        id: ampmText

        anchors.right: parent.right
        anchors.baseline: parent.top
        anchors.baselineOffset:  root.style.titleBaselineOffset

        visible: timePicker.hourMode == DateTime.TwelveHours

        width: (!visible ? 0 : implicitWidth)

        font.family: Theme.fontFamilyLight
        font.pixelSize: Theme.fontSizeExtraLarge

        color: Theme.foregroundColor

        text: timePicker.hours >= 12 ? " PM" : " AM"
    }

    content: TimePicker {
        id: timePicker

        anchors.centerIn: parent
    }


    Component.onCompleted: {
        if (!root.hours) root.hours = timePicker.hours
        if (!root.minutes) root.minutes = timePicker.minutes
    }

    onStatusChanged: {
        if (status == PageStatus.Activating) {
            timePicker.hours = root.hours
            timePicker.minutes = root.minutes
        }
    }

    onAccepted: {
        hours = timePicker.hours
        minutes = timePicker.minutes
    }
}
