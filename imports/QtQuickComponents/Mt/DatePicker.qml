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
import QtQuickComponents.Mt.Theme 1.0
import "private/DateTime.js" as DateTime
import "private" // DeprecationWarning

Rectangle {
    /*! \qmlproperty int QtQuickComponents.Mt1.0::DatePicker::day

        The displayed day. The default value is \c {current day}.
    */
    property int day    // 1..31

    /*! \qmlproperty int QtQuickComponents.Mt1.0::DatePicker::month

        The displayed month. The default value is \c {current month}.
    */
    property int month  // 1..12

    /*!
        \qmlproperty int QtQuickComponents.Mt1.0::DatePicker::year

        The displayed year.     The default value is \c {current year}.

    */
    property int year

    /*! \qmlproperty int QtQuickComponents.Mt1.0::DatePicker::minimumYear

        The minimum year shown on the tumbler. You should set this property only
        once during the construction. If you modify it afterwards everything is
        uninitialized. The default value is \c {current year - 2}. The value is
        optional.
    */
    property int minimumYear // default: now - 2

    /*! \qmlproperty int QtQuickComponents.Mt1.0::DatePicker::maximumYear

        The maximum year shown on the tumbler. You should set this property only
        once during the construction. If you modify it afterwards everything is
        uninitialized. The default value is \c {current year + 20}. The value is
        optional.
    */
    property int maximumYear // default: now + 20


    //
    // implementation below
    //

    id: datePicker
    implicitWidth: 320-11-11
    implicitHeight: row.implicitHeight

    Connections { target: yearTumbler; onMovingChanged: handleMovementEnded() }
    Connections { target: monthTumbler; onMovingChanged: handleMovementEnded() }
    Connections { target: dayTumbler; onMovingChanged: handleMovementEnded() }

    function handleMovementEnded() {
        if(!yearTumbler.moving && !monthTumbler.moving && !dayTumbler.moving) {
            day = selectedDay; month = selectedMonth; year = selectedYear;
        }
    }

    property int selectedDay: dayTumbler.currentIndex + 1
    property int selectedMonth: monthTumbler.currentIndex + 1
    property int selectedYear: yearTumbler.currentIndex + minimumYear
    property int daysInSelectedMonth: DateTime.daysInMonth(selectedYear, selectedMonth)

    onDayChanged: {
        // Changed via API, days are updated by onMonthChanged and onYearChanged
        if (!dayTumbler.moving && !dayTumbler.pressed) {
            internal.validateDate();
            internal.updateDayList();
        }
    }

    onMonthChanged: {
        // Updates days in month.
        internal.validateDate();
        monthTumbler.currentIndex = datePicker.month - 1;
        internal.updateDayList();
    }

    onYearChanged: {
        // Updates days in current month of the current the year.
        internal.validateDate();
        yearTumbler.currentIndex = datePicker.year - minimumYear;
        internal.updateDayList();
    }

    onMinimumYearChanged: internal.updateYearList()
    onMaximumYearChanged: internal.updateYearList()

    ListModel { id: yearsModel; ListElement { text: "foo" } } // foo = workaround for QTBUG-21643
    ListModel { id: monthsModel; ListElement { text: "foo"; annotation: "foo" } }
    ListModel { id: daysModel; ListElement { text: "foo" } }

    QtObject {
        id: internal
        Component.onCompleted: {
            validateDate();
            updateYearList();

            monthsModel.clear();
            for (var m = 1; m <= 12; ++m) {
                monthsModel.append({"text" : "" + m, "annotation" : DateTime.shortMonthName(m)});
            }
            monthTumbler.currentIndex = datePicker.month - 1;

            daysModel.clear();
            updateDayList();
        }

        function validateDate() {
            if(!minimumYear) {
                var now = new Date;
                minimumYear = now.getFullYear() - 2;
            }
            if(!maximumYear) {
                var now = new Date;
                maximumYear = now.getFullYear() + 20;
            }
            if(!year || !month || !day) {
                var now = new Date;
                year = now.getFullYear();
                month = now.getMonth()+1;
                day = now.getDate();
            }

            datePicker.year = Math.max(minimumYear, Math.min(maximumYear, datePicker.year));
            datePicker.month = Math.max(1, Math.min(12, datePicker.month));
            datePicker.day = Math.max(1, Math.min(DateTime.daysInMonth(datePicker.year, datePicker.month), datePicker.day));
        }

        function updateYearList() {
            yearsModel.clear();
            for (var i = datePicker.minimumYear; i <= datePicker.maximumYear; ++i) {
                yearsModel.append({"text" : "" + i})
            }
            validateDate();

            yearTumbler.currentIndex = -1;  // force update
            yearTumbler.currentIndex = datePicker.year - datePicker.minimumYear;
        }

        function updateDayList() {
            var daysInMonth = DateTime.daysInMonth(datePicker.year, datePicker.month);
            while (daysModel.count > daysInMonth) {
                daysModel.remove(daysModel.count - 1);
            }

            while (daysModel.count < daysInMonth) {
                daysModel.append({"text" : "" + (daysModel.count + 1)});
            }

            dayTumbler.currentIndex = -1;  // force update
            dayTumbler.currentIndex = datePicker.day - 1;
        }
    }

    Row {
        id: row

        anchors.centerIn: parent
        height: 184+1+1
        spacing: 2 // + slash
        Tumbler {
            id: dayTumbler

            width: 70
            anchors { top: row.top; bottom: row.bottom }
            model: daysModel;
            delegate: annotatedDelegate;
            fontBold: true; loop: true
            onCurrentItemChanged: { // day-name annotation changes too often to be kept in model and update for whole month at once
                var item = currentItem // N9 port: Qt.binding, was a bare function (pre-alpha Qt 5)
                item.annotation = Qt.binding(function() {
                    return (!item.isCurrentItem) ? "" : DateTime.dayOfWeek(selectedYear, selectedMonth, selectedDay);
                })
            }
            onCurrentIndexChanged: {
                if (moving)
                    datePicker.day = currentIndex + 1
            }
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: "/"; color: Theme.foregroundColor // N9 port: was "black"
            font.pixelSize: 36; font.bold: false;
        }
        Tumbler {
            id: monthTumbler

            width: 70
            anchors { top: row.top; bottom: row.bottom }
            model: monthsModel
            delegate: annotatedDelegate
            fontBold: true; loop: true
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: "/"; color: Theme.foregroundColor // N9 port: was "black"
            font.pixelSize: 36; font.bold: false;
        }
        Tumbler { id: yearTumbler; width: 118; anchors.top: row.top; anchors.bottom: row.bottom; model: yearsModel;
            fontBold: true
        }
    }
    ColorizedImage {
        source: 'images/tumbler/top.png'; color: Theme.accentColor;
        anchors { top: row.top; left: parent.left; right: parent.right }
    }
    ColorizedImage {
        source: 'images/tumbler/bottom.png'; color: Theme.accentColor;
        anchors { bottom: row.bottom; left: parent.left; right: parent.right }
    }

    Component {
        id: annotatedDelegate
        Item {
            property alias annotation: annotationText.text

            anchors.left: parent.left
            anchors.right: parent.right
            height: tumbler.view.itemHeight

            // Should be Tumbler.isCurrentItem attached property - should be possible to add this from the plugin
            property bool isCurrentItem: PathView.isCurrentItem | ListView.isCurrentItem

            // Should be Tumbler.view attached property - should be possible to add them this the plugin
            property variant tumbler: PathView.view ? PathView.view : ListView.view

            Text {
                id: mainText
                anchors.centerIn: parent
                text: model.text
                font.pixelSize: 36
                font.bold: tumbler.view.fontBold
                color: {
                    if(!tumbler.view.highlighted && !parent.isCurrentItem && tumbler.view.moving) return "lightgray";
                    if(tumbler.view.highlighted || !parent.isCurrentItem) return "white";
                    return tumbler.view.textColor;
                }

                Behavior on color { ColorAnimation { duration: 100 } }
            }
            Text {
                id: annotationText
                anchors.top: mainText.bottom; anchors.horizontalCenter: mainText.horizontalCenter
                text: model.annotation ? model.annotation : ""
                opacity: parent.isCurrentItem ? 1 : 0

                Behavior on opacity { NumberAnimation { duration: 100 } }
                font.pixelSize: 12
                color: {
                    if(!tumbler.view.highlighted && !parent.isCurrentItem && tumbler.view.moving) return "lightgray";
                    if(tumbler.view.highlighted || !parent.isCurrentItem) return "white";
                    return tumbler.view.textColor;
                }
            }
        }
    }

    DeprecationWarning {
        target: datePicker
        message: "DatePicker is deprecated. Use DatePickerPage instead, to get more flexibility you can use CalendarView component."
    }
}

