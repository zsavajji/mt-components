/****************************************************************************
**
** Copyright (C) 2011 Nokia Corporation and/or its subsidiary(-ies).
** All rights reserved.
**
** This file is part of the Meltemi project, do not distribute
**
****************************************************************************/

/** Formats given time from number to string
 * @param time as milliseconds
 * @return time as a formatted string
 */
function formatTime(milliseconds) {
    if (typeof(milliseconds) !== "number" || isNaN(milliseconds) || milliseconds < 1000) {
        return "-"
    }

    /* Use the dummy date explicitly, since milliseconds is counted from UTC epoc
       but the Date.getHours will return hours in current timezone, so 0 milliseconds might not be
       0 hours! */
    var date = new Date(2000, 1, 1, 0, 0, 0, milliseconds)
    if (date.getHours() == 0) {
        return Qt.formatTime(date, "mm:ss")
    } else {
        return Qt.formatTime(date, "h:mm:ss")
    }
}
