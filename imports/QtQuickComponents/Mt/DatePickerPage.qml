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
import "private" // PickerPage

/*!
    \qmlclass DatPickerPage
    \inherits Page
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup pickers
    \since QtQuickComponents.Mt 1.0

    \brief Shows the date picker page.

    \section1 Showing a Date Picker Page

    The code snippet below illustrates how to create a DatePickerPage.

    \sa Page

    \qml

    import QtQuick 2.0
    import QtQuickComponents.Mt 1.0

    ApplicationWindow {
        initialPage: firstPage

        Page {
            id: firstPage
            Button {
                id: dateButton
                text: "Select date"
                onClicked: pageStack.push(datePickerPage)
            }
        }

        DatePickerPage {
            id: datePickerPage

            titleText: "Select date"

            acceptButtonText: "Ok"
            rejectButtonText: "Cancel"

            onAccepted: {
                dateButton.text = Qt.formatDate(date, "dd / MMM / yyyy")
            }
        }
    }

    \endqml
*/

PickerPage {
    id: root

    /*! \qmlproperty date QtQuickComponents.Mt1.0::DatePickerPage::date

        date property holds the current date selected in the DatePickerPage.
        Can be used to specify the initial value to display.

        The default value is \c {current date}.
    */
    property date date

    /*! \qmlproperty int QtQuickComponents.Mt1.0::DatePickerPage::firstDayOfWeek

        Specifies the first day of the week in calendar display.
        Possible values are DateTime.Monday and DateTime.Sunday.

        The default value is \c DateTime.Monday.
    */
    property alias firstDayOfWeek: calendarView.firstDayOfWeek

    /*! \qmlproperty bool QtQuickComponents.Mt1.0::DatePickerPage::showWeekNumbers

        Indicates if the week numbers should be shown in calendar display.

        The default value is \c false.
    */
    property alias showWeekNumbers: calendarView.showWeekNumbers

    /*! \qmlproperty bool QtQuickComponents.Mt1.0::DatePickerPage::highlightWeekends

        Indicates if weekends should be highlighted in calendar display.

        The default value is \c false.
    */
    property alias highlightWeekends: calendarView.highlightWeekends

    content: CalendarView {
        id: calendarView
        anchors.centerIn: parent
    }

    Component.onCompleted: {
        if (isNaN(root.date.getDate)) // if the date is not properly set - take the default one from calendarView
            root.date = calendarView.selectedDate
    }

    onStatusChanged: {
        if (status == PageStatus.Activating)
            calendarView.selectedDate = root.date
    }

    onAccepted: {
        root.date = calendarView.selectedDate
    }
}
