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
    toolBar: commonTools
    title: "Calendar View Page"

    CalendarView {
        id: calendarView

        firstDayOfWeek: sundaySwitch.checked ? DateTime.Sunday : DateTime.Monday
        showWeekNumbers: showWeekNumbersSwitch.checked
        highlightWeekends: highlightWeekendsSwitch.checked

        // N9 port: sample events on a few days of the months around the selected date, instead
        // of a QtOrganizer model over calendarViewPage-data.ics (no QtOrganizer here). This is
        // all MonthGridDelegate asks of it.
        organizer: QtObject {
            property var items: {
                var d = calendarView.selectedDate, r = []
                for (var m = -1; m <= 1; ++m)
                    [3, 8, 14, 15, 21, 27].forEach(function (day) { r.push(new Date(d.getFullYear(), d.getMonth() + m, day, 10)) })
                return r
            }
            function containsItems(start, end) {
                return items.some(function (t) { return t >= start && t < end })
            }
        }

        onSelectedDateClicked: selectedDateClickedLabel.text = "Do something @" + Qt.formatDate(selectedDate, "dth MMM yyyy")

    }

    Flickable {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: calendarView.bottom
        anchors.bottom: parent.bottom
        anchors.topMargin: 2

        clip: true
        contentHeight: controls.height + controls.anchors.margins * 2
        flickableDirection: Flickable.VerticalFlick


        Column {
            id: controls
            width: parent.width

            // N9 port: ListActionItems, as Switch.text's deprecation banner asks
            ListActionItem {
                width: parent.width
                title: "First day of week Sunday"
                actionItem: Switch { id: sundaySwitch }
            }

            ListActionItem {

                width: parent.width
                title: "Show week numbers"
                actionItem: Switch { id: showWeekNumbersSwitch }
            }

            ListActionItem {

                width: parent.width
                title: "Highlight weekends"
                actionItem: Switch { id: highlightWeekendsSwitch }
            }

            Label {
                id: selectedDateClickedLabel
                text: "No selected date clicked"
            }

            Label {
                id: selectedDateLabel
                text: Qt.formatDate(calendarView.selectedDate, "dd/MM/yyyy")
            }
        }
    }
}
