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
import QtQml 2.15 // Binding.restoreMode

import "Style"                    // Style
import "private" // CircleControl CircleCenter
import "private/ImageProvider.js" as ImageProvider

/*!
    \qmlclass TimePicker
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \since 1.0

    The time picker component.
    \list
    \o \l minutes
    \o \l hours
    \o \l hourMode
    \o \l minutesPressed
    \o \l hoursPressed
    \endlist

    \section1 Showing a Time Picker

    The code snippet below illustrates how to create a TimePicker.

    \sa DatePicker

    \qml
        TimePicker {
            id: TimePicker

            hourMode: DateTime.TwentyFourHours
        }
    \endqml
*/

Item {
    id: timePicker

    /*! \qmlproperty int QtQuickComponents.Mt1.0::TimePicker::minutes

        The selected minutes. Minutes go from 0 - 59 minutes.

        The default value is \c 0.
    */
    property int minutes: 0

    /*! \qmlproperty int QtQuickComponents.Mt1.0::TimePicker::hours

        The displayed hour. Hours go from 0 - 23 hours.

        The default value is \c 9.
    */
    property int hours: 9

    /*! \qmlproperty enum QtQuickComponents.Mt1.0::TimePicker::hourMode

        Sets the TimePicker to show time in either 24-hour or 12-hour clock
        format. The valid values are \c DateTime.TwentyFourHours and \c
        DateTime.TwelveHours. The default value is the 12-hour time format.

        The default value is the 12-hour time format.
    */
    property int hourMode: DateTime.TwelveHours

    /*! \qmlproperty bool QtQuickComponents.Mt1.0::TimePicker::hourMode

        This property holds whether the minute hand is currently pressed.
        This is a readonly property.
    */
    property bool minutesPressed: minuteHand.active

    /*! \qmlproperty bool QtQuickComponents.Mt1.0::TimePicker::hoursPressed

        This property holds whether the hour hand is currently pressed.
        This is a readonly property.
    */
    property bool hoursPressed: hourHand.active

    /********************** PRIVATE *************************/
    /*! \internal */
    property Style __style: Style {}

    /*! \internal */
    onMinutesChanged: {
        // Rule out invalid changes via API
        if (minutes < 0 || minutes >= 60)
            minutes = 0;

    }

    /*! \internal */
    onHoursChanged: {
        // Rule out invalid changes via API
        if (hours < 0 || hours >= 24)
            hours = 0;
    }

    /*! \internal */
    implicitWidth: 214

    /*! \internal */
    implicitHeight: 214

    CircleControl {
        id: minuteHand

        anchors.centerIn: parent

        amSource: ImageProvider.toImageUrl("qgm_timepicker_background_am_minutes_" + __style.themeString)
        pmSource: ImageProvider.toImageUrl("qgm_timepicker_background_pm_minutes_" + __style.themeString)
        activeSource: ImageProvider.toImageUrl("qgm_timepicker_background_minutes_pressed_" + __style.themeString)

        circleLength: 60
        amMode: hours < 12

        text: {
            if (value < 10) return "0" + value;
            return value
        }

        Binding {
            restoreMode: Binding.RestoreBinding // 5.15's default, without its warning
            target: minuteHand; property: "value"; value: timePicker.minutes; when: !minuteHand.active
        }
        Binding {
            restoreMode: Binding.RestoreBinding // 5.15's default, without its warning
            target: timePicker; property: "minutes"; value: minuteHand.value; when: minuteHand.active
        }
    }

    CircleControl {
        id: hourHand

        anchors.centerIn: parent

        amSource: ImageProvider.toImageUrl("qgm_timepicker_background_am_hours_" + __style.themeString)
        pmSource: ImageProvider.toImageUrl("qgm_timepicker_background_pm_hours_" + __style.themeString)
        activeSource: ImageProvider.toImageUrl("qgm_timepicker_background_hours_pressed_" + __style.themeString)

        circleLength: 12
        rounds: 2
        amMode: hours < 12
        text: {
            if (hourMode == DateTime.TwelveHours && value > 12)
                return value - 12
            else if (hourMode == DateTime.TwelveHours && value == 0)
                return value + 12
            return value
        }

        Binding {
            restoreMode: Binding.RestoreBinding // 5.15's default, without its warning
            target: hourHand; property: "value"; value: timePicker.hours; when: !hourHand.active
        }
        Binding {
            restoreMode: Binding.RestoreBinding // 5.15's default, without its warning
            target: timePicker; property: "hours"; value: hourHand.value; when: hourHand.active
        }
    }

    CircleCenter {
        id: centerCircle

        anchors.centerIn: parent

        text: hourMode == DateTime.TwentyFourHours ? "+12" : hourHand.value < 12 ? "AM" : "PM"

        onActiveChanged: {
            if (active)
                timePicker.hours = timePicker.hours < 12 ? timePicker.hours + 12 : timePicker.hours - 12;
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent

        property real iniMouseAngle: 0

        preventStealing: centerCircle.active || hourHand.active || minuteHand.active
        onPressed: {
            var deltaX = width / 2 - mouseX
            var deltaY = mouseY - height / 2
            var dist = Math.sqrt(deltaX * deltaX + deltaY * deltaY)

            if (dist < centerCircle.width / 2)
                centerCircle.active = true
            else if (dist < hourHand.width / 2)
                hourHand.active = true
            else if (dist < minuteHand.width / 2)
                minuteHand.active = true

            iniMouseAngle = Math.atan2(deltaX, deltaY)
        }

        onReleased: {
            centerCircle.active = false
            hourHand.active = false
            minuteHand.active = false
        }

        onPositionChanged: {
            if (hourHand.active || minuteHand.active) {
                var deltaX = width / 2 - mouseX;
                var deltaY = mouseY - height / 2;
                var newMouseAngle = Math.atan2(deltaX, deltaY)

                if (hourHand.active)
                    hourHand.mouseOffset = (newMouseAngle - iniMouseAngle) / (2 * Math.PI);
                else
                    minuteHand.mouseOffset = (newMouseAngle - iniMouseAngle) / (2 * Math.PI);

                iniMouseAngle = newMouseAngle;
            }
        }
    }
}
