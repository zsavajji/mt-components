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

.pragma library

function amText() {
    return "AM";
}

function pmText() {
    return "PM";
}

function daysInMonth(year, month) {
    // Months in JavaScript starts from zero
    // January is 0, February is 1, and so on.
    return 32 - new Date(year, month - 1, 32).getDate();
}

function shortMonthName(month) {
    var formattedMonth = new Date(2011, month - 1);
    return Qt.formatDate(formattedMonth, "MMMM");
}

function dayOfWeek(year, month, day) {
    var date = new Date(year, month - 1, day)
    return Qt.formatDate(date, "dddd");
}

// The below function is copy-pasted from: http://www.meanfreepath.com/support/getting_iso_week.html

/*!
 * @brief Returns the week number for the date.
 *
 * @param date The date of month
 * @param dowOffset The day of week the week "starts" on for your locale - it can be from 0 to 6.
 * If dowOffset is 1 (Monday),
 * the week returned is the ISO 8601 week number.
 *
 * @returns Week number
 */
function getWeek(date, dowOffset)
{
    /*getWeek() was developed by Nick Baicoianu at MeanFreePath: http://www.meanfreepath.com */

    dowOffset = typeof(dowOffset) == 'int' ? dowOffset : 0; //default dowOffset to zero
    var newYear = new Date(date.getFullYear(),0,1);
    var day = newYear.getDay() - dowOffset; //the day of week the year begins on
    day = (day >= 0 ? day : day + 7);
    var daynum = Math.floor((date.getTime() - newYear.getTime() -
        (date.getTimezoneOffset()-newYear.getTimezoneOffset())*60000)/86400000) + 1;
    var weeknum;
    //if the year starts before the middle of a week
    if(day < 4) {
        weeknum = Math.floor((daynum+day-1)/7) + 1;
        if(weeknum > 52) {
            var nYear = new Date(date.getFullYear() + 1,0,1);
            var nday = nYear.getDay() - dowOffset;
            nday = nday >= 0 ? nday : nday + 7;
            /*if the next year starts before the middle of the week, it is week #1 of that year*/
            weeknum = nday < 4 ? 1 : 53;
        }
    } else {
        weeknum = Math.floor((daynum+day-1)/7);
    }

    return weeknum;
};

/*!
 * @brief Returns first week day of month
 *
 * @param date The date
 * @param weekStartsFromSunday True if week starts from sunday
 *
 * @returns Day number
 */
function firstWeekDayOfMonth(date, weekStartsFromSunday)
{
    if (weekStartsFromSunday) {
        // [Sun] [Mon] [Tue] [Wed] [Thu] [Fri] [Sat]
        return new Date(date.getFullYear(), date.getMonth(), 1).getDay(); // 0-6
    } else {
        // [Mon] [Tue] [Wed] [Thu] [Fri] [Sat] [Sun]
        var day = new Date(date.getFullYear(), date.getMonth(), 1).getDay() - 1; // 0-6
        if (day < 0)
            return 6;
        else
            return day;
    }
}

/*!
 * @brief Returns last week day of month
 *
 * @param date The date
 * @param weekStartsFromSunday True if week starts from sunday
 *
 * @returns Day number
 */
function lastWeekDayOfMonth(date, weekStartsFromSunday)
{
    if (weekStartsFromSunday) {
        // [Sun] [Mon] [Tue] [Wed] [Thu] [Fri] [Sat]
        return new Date(date.getFullYear(), date.getMonth() + 1, 0).getDay(); // 0-6
    } else {
        // [Mon] [Tue] [Wed] [Thu] [Fri] [Sat] [Sun]
        var day = new Date(date.getFullYear(), date.getMonth() + 1, 0).getDay() - 1; // 0-6
        if (day < 0)
            return 6;
        else
            return day;
    }
}

/*!
 * @brief Verify the same dates.
 *
 * @param date1 The first date to compare
 * @param date2 The second date to compare
 *
 * @returns The function returns true, if date1 and date2 are same, otherwise - false.
 */
function isSameDate(date1, date2)
{
    return date1.getFullYear() == date2.getFullYear()
            && date1.getMonth() == date2.getMonth()
            && date1.getDate() == date2.getDate();
}

/*!
 * @brief Returns true if given year is leap year
 *
 * @param fullYear Year with 4 digits
 *
 * @returns True or false
 */
function isLeapYear(fullYear)
{
    if (fullYear % 400 === 0)
        return true;
    if (fullYear % 100 === 0)
        return false;
    if (fullYear % 4 === 0)
        return true;
    return false;
}

/*!
 * @brief Returns true if given year has leap week
 *
 * @param fullYear Year with 4 digits
 *
 * @returns True or false
 */
function hasLeapWeek(fullYear)
{
    // Special rules for leap weeks: 53 weeks if Jan 1st is Thursday OR leap year AND Jan 1st is Wednesday
    var day = new Date(fullYear, 0, 1).getDay(); // 0 to 6

    // [Sun] [Mon] [Tue] [Wed] [Thu] [Fri] [Sat]
    if (day == 4 || (day == 3 && isLeapYear(fullYear))) {
        // console.log("hasLeapWeek: true")
        return true; // Year has leap week
    }

    // Year has NOT leap week
    // console.log("hasLeapWeek: false")
    return false;
}

/*!
 * @brief Returns Number of week of given date
 *
 * @param date The date
 * @param weekStartsFromSunday True if week starts from sunday
 *
 * @returns Week number
 */
function weekNumber(date, weekStartsFromSunday)
{
    if (weekStartsFromSunday) {
        return getWeek(date, 0);
    } else {
        // European calendar
        var year = date.getFullYear();
        var when = new Date(year, date.getMonth(), date.getDate());
        var newYear = new Date(year, 0, 1);
        var modDay = newYear.getDay();
        if (modDay === 0)
            modDay=6;
        else
            modDay--;

        var daynum = ((Date.UTC(year,when.getMonth(),when.getDate(),0,0,0) - Date.UTC(year,0,1,0,0,0)) /1000/60/60/24) + 1;

        if (modDay < 4 ) {
            var weeknum = Math.floor((daynum+modDay-1)/7)+1;
        } else {
            var weeknum = Math.floor((daynum+modDay-1)/7);
            if (weeknum == 0) {
                year = year--; // Week comes from prev year
                var prevNewYear = new Date(year, 0, 1);
                var prevmodDay = prevNewYear.getDay();
                if (prevmodDay === 0) {
                    prevmodDay = 6;
                } else {
                    prevmodDay--;
                }

                if (prevmodDay < 5) { // Week 1st thursday is less than 5
                    weeknum = 53;
                } else {
                    weeknum = 52;
                }
            }
        }

        // console.log("weekNumber - NOT weekStartsFromSunday - date: " + date + " week: " + weeknum)

        return weeknum;
    }
}

/*!
 * @brief Last week number of given year
 *
 * @param fullYear Year with 4 digits
 *
 * @returns True or false
 */
function yearsLastWeekNumber(fullYear)
{
    if (hasLeapWeek(fullYear))
        return 53;
    else
        return 52;
}

/*!
 * @brief Compares two dates and returns number of months between dates.
 *
 * @param date1 The first date to compare
 * @param date2 The second date to compare
 *
 * @returns Number of months
 *
 */
function monthDiffer(date1, date2)
{
    var months;
    months = (date2.getFullYear() - date1.getFullYear()) * 12;
    months -= date1.getMonth();
    months += date2.getMonth();
    return months;
}
