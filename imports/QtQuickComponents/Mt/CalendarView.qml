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
import "private/DateTime.js" as DateTimeUtils
import "private/CalendarView.js" as CalendarViewUtils
import "private"        // MonthGridDelegate

/*!
    \qmlclass CalendarView
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup pickers
    \brief A calendar view
    \since QtQuickComponents.Mt 1.0

    // TODO: add docs
*/


Item {
    id: calendarView

    /* public */
    property date selectedDate: new Date()
    property int firstDayOfWeek: DateTime.Monday
    property bool showWeekNumbers: false
    property bool highlightWeekends: false
    property date currentMonth
    property var organizer: null // N9 port: was a QtOrganizer OrganizerModel (no QtOrganizer here)

    //* Deprecated stuff will be removed soon
    property string titleText
    onTitleTextChanged: console.log("[Deprecated]: Please remove this from being used")
    signal titleClicked()
    //***************************************

    signal selectedDateClicked()

    /* private */
    property int __pathViewPreviousIndex
    property int __eightColumnWidth: width / 8
    property int __sevenColumnWidth: 44
    property int __rowHeight: 38
    property date __currentDate: new Date()

    implicitWidth: 320 - Theme.pageMargin * 2
    implicitHeight: 318

    onCurrentMonthChanged: {

        // No need to update the model if the month change is caused by user interaction
        if (monthGridPathView.userInteracting)
        {
            monthGridPathView.userInteracting = false
            return
        }

        monthGridPathView.monthList = CalendarViewUtils.updatePathViewModel(monthGridPathView.currentIndex, currentMonth);
    }

    onSelectedDateChanged: {
        var diff = DateTimeUtils.monthDiffer(currentMonth, selectedDate)
        if (diff === 1)
            monthGridPathView.incrementCurrentIndex()
        else if (diff === -1)
            monthGridPathView.decrementCurrentIndex()
        else if (diff !== 0) {
            currentMonth = new Date(selectedDate.getFullYear(), selectedDate.getMonth(), 1)

            monthGridPathView.monthList = CalendarViewUtils.updatePathViewModel(monthGridPathView.currentIndex, currentMonth);
        }
    }

    // Title
    Text {
        id: title

        anchors.topMargin: 14
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.left: parent.left
        horizontalAlignment: Text.AlignHCenter
        font.family: Theme.fontFamilyRegular
        color: Theme.foregroundColor
        font.pixelSize: Theme.fontSizeMedium
        text: Qt.formatDateTime(currentMonth, "MMM yyyy")
        MouseArea {
            anchors.fill: parent
            onClicked: {
                console.log("[Deprecated]: titleClicked signal ain't anymore emitted. Please remove this from being used")
                monthPickerDialog.seedMonth = currentMonth
                monthPickerDialog.open()
            }
        }
    }

    // Sun Mon Thu ...
    Row {
        id: dayLabels

        anchors.top: title.bottom
        anchors.topMargin: 16
        anchors.left: parent.left
        anchors.leftMargin: showWeekNumbers ? __eightColumnWidth : -5

        Repeater {
            model: 7
            Text {
                id: dayLabelsText

                function dayColor() {
                    if (highlightWeekends)
                        if (index == 6 ||
                                (firstDayOfWeek == DateTime.Sunday && index == 0) ||
                                (firstDayOfWeek == DateTime.Monday && index == 5))
                            return "red"

                    return  Theme.accentColor
                }

                function dayText() {
                    if (firstDayOfWeek == DateTime.Sunday) {
                        var days = ['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT']
                        return days[index]
                    } else if (firstDayOfWeek == DateTime.Monday) {
                        var days = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN']
                        return days[index]
                    }
                }

                width: showWeekNumbers ? __eightColumnWidth : __sevenColumnWidth
                horizontalAlignment: Text.AlignHCenter
                font.family: Theme.fontFamilyRegular
                font.pixelSize: Theme.fontSizeSmall
                color: dayColor()
                text: qsTr(dayText())
            }
        }
    }

    // Calendar
    PathView {
        id: monthGridPathView

        property variant monthList
        property bool userInteracting: false

        anchors.top: dayLabels.bottom
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right

        model: monthList
        clip: true
        interactive: false

        preferredHighlightBegin: 0.5
        preferredHighlightEnd: 0.5

        onOffsetChanged: {
            if (offset % 1.0 === 0 && __pathViewPreviousIndex !== currentIndex) {
                userInteracting = true

                var resp = CalendarViewUtils.handlePathViewIndexChange(currentIndex, __pathViewPreviousIndex);
                currentMonth = new Date(currentMonth.getFullYear(), currentMonth.getMonth() + resp, 1);
                var updateIndex = (currentIndex + 3 + resp) % 3;
                var tmpList = monthList
                tmpList[updateIndex] = new Date(currentMonth.getFullYear(), currentMonth.getMonth() + resp, 1);
                __pathViewPreviousIndex = currentIndex;
                monthList = tmpList
            }
        }

        delegate: MonthGridDelegate {
            id: monthGridDelegate
            width: monthGridPathView.width
            height: monthGridPathView.height
        }

        path: Path {
            // Three delegates always in the memory. Delegates updated as needed.
            startX: monthGridPathView.width / 2
            startY: -monthGridPathView.height - 5
            PathLine {
                x: monthGridPathView.width / 2
                y: monthGridPathView.height * 2 + 5
            }
        }
    }

    Component.onCompleted: {
        __pathViewPreviousIndex = monthGridPathView.currentIndex;
    }

    MonthPickerDialog {
        id: monthPickerDialog

        onAccepted: currentMonth = seedMonth
    }
}
