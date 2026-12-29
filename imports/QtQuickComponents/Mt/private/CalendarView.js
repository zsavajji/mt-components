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
.import "DateTime.js" as DateTimeUtils

/*!
 * @brief Returns dates for month view
 *
 * @param fromDate The first date of primary month
 * @param weekStartsFromSunday True if week starts from sunday
 * @param index Element index
 *
 * @returns Corresponding day
 */
function getDay(fromDate, weekStartsFromSunday, index)
{
    var firstPrimaryMonthIndex = DateTimeUtils.firstWeekDayOfMonth(fromDate, weekStartsFromSunday) - 1;
    return new Date(fromDate.getFullYear(), fromDate.getMonth(), index - firstPrimaryMonthIndex);
}

/*!
 * @brief Returns week numbers from month view
 *
 * @param fromDate The first date of primary month
 * @param weekStartsFromSunday True if week starts from sunday
 * @param index element index
 *
 * @returns Corresponding week number
 */
function getWeekNumber(fromDate, weekStartsFromSunday, index)
{

    var startWeek = DateTimeUtils.weekNumber(fromDate, weekStartsFromSunday);
    var lastWeekOfYear = DateTimeUtils.yearsLastWeekNumber(fromDate.getFullYear());
    if (startWeek < 1) {
        startWeek = lastWeekOfYear; // Fix wrong week got from .weekNumber()
    }
    if (lastWeekOfYear < startWeek) {
        lastWeekOfYear = startWeek;
    }

    if (index == 0)
        return startWeek;

    var nextWeek = startWeek + index;
    if (nextWeek > lastWeekOfYear) {
        nextWeek -= lastWeekOfYear;
    }
    return nextWeek;
}

/*!
 * @brief Detects swipe direction by index change
 *
 * @param newIndex Current index of view
 * @param oldIndex Previous index of view
 *
 * @returns Direction of swipe
 */
function handlePathViewIndexChange(newIndex, oldIndex)
{
    var step = 0;
    if (newIndex === 0 && oldIndex === 1) {
        step = -1;
    } else if (newIndex === 1 && oldIndex === 2) {
        step = -1;
    } else if (newIndex === 2 && oldIndex === 0) {
        step = -1;
    } else if (newIndex === 0 && oldIndex === 2) {
        step = 1;
    } else if (newIndex === 1 && oldIndex === 0) {
        step = 1;
    } else if (newIndex === 2 && oldIndex === 1) {
        step = 1;
    } else {
        return 0;
    }

    return step;
}

/*!
 * @brief Updates selected day according new month
 *
 * @param monthStep Month step
 * @param date Previous selected day
 *
 * @returns The function returns new selected date
 */
function updateSelectedDate(monthStep, date)
{
    console.log("Update selected date: " + monthStep + ", " + date);
    var newSelectedDate = new Date(date.getFullYear(), date.getMonth() + monthStep, 1);
    var lastDayInMonth = DateTimeUtils.daysInMonth(newSelectedDate.getMonth());
    var day = date.getDate();
    if (lastDayInMonth < day)
        newSelectedDate.setDate(lastDayInMonth)
    else
        newSelectedDate.setDate(day)

    return newSelectedDate;
}

/*!
 * @brief The function updates PathView model when switching to another month
 *
 * @param index Current index in the PathView
 * @param newMonth New month to be set visible in CalendarView
 *
 * @returns The new PathView model of 3 items to be used in CalendarView
 */
function updatePathViewModel(index, newMonth)
{
    index = index < 0 ? 0 : index

    var tmpList = [3]
    tmpList[index] = newMonth

    index = (index + 1) % 3;
    tmpList[index] = new Date(newMonth.getFullYear(), newMonth.getMonth() + 1, 1)

    index = (index + 1) % 3;
    tmpList[index] = new Date(newMonth.getFullYear(), newMonth.getMonth() - 1, 1)

    return tmpList
}

