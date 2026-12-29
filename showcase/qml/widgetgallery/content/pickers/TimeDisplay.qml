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

Item {
    id: timeDisplay

    property int minutes
    property int hours

    property bool minutesActive: false
    property bool hoursActive: false
    property int hourMode

    implicitHeight: 35
    implicitWidth: childrenRect.width

    Text {
        id: hoursText

        function formatHours() {
            var hoursTmp = hours
            if (hourMode == DateTime.TwelveHours && hours > 12)
                hoursTmp -= 12
            else if (hourMode == DateTime.TwelveHours && hours == 0)
                hoursTmp += 12

            if (hoursTmp < 10)
                return "0" + hoursTmp;
            else
                return "" + hoursTmp;
        }

        anchors.bottom: parent.bottom
        anchors.left: parent.left

        text: formatHours()
        color: hoursActive ? Theme.accentColor : Theme.foregroundColor
        font.pixelSize: 30
    }

    Text {
        id: separator

        anchors.bottom: parent.bottom
        anchors.left: hoursText.right
        text: ":"
        color: Theme.foregroundColor
        font.pixelSize: 30
    }

    Text {
        id: minutesText

        function formatMinutes() {
            if (minutes < 10)
                return "0" + minutes
            else
                return "" + minutes
        }

        anchors.bottom: parent.bottom
        anchors.left: separator.right

        text: formatMinutes()
        color: minutesActive ? Theme.accentColor : Theme.foregroundColor
        font.pixelSize: 30
    }

    Text {
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 3
        anchors.leftMargin: 5
        anchors.left: minutesText.right

        text: hourMode == DateTime.TwelveHours && hours >= 12 ? "PM" : "AM"
        font.pixelSize: 15
        color: Theme.foregroundColor
        opacity: hourMode == DateTime.TwelveHours
    }

}
