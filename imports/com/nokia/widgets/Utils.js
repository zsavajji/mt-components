/****************************************************************************
**
** This file contains general functions to handle db access.
**
** Copyright (C) 2011 Nokia Corporation and/or its subsidiary(-ies).
**
** This material, including documentation and any related
** computer programs, is protected by copyright controlled by
** Nokia Corporation. All rights are reserved. Copying,
** including reproducing, storing, adapting or translating, any
** or all of this material requires the prior written consent of
** Nokia Corporation. This material also contains confidential
** information which may not be disclosed to others without the
** prior written consent of Nokia Corporation.
**
****************************************************************************/

.pragma library

function humanReadableDate(datestr) {
    var date;
    if (typeof(datestr) == "Date")
        date = datestr;
    else
        date = new Date(datestr);

    var today = new Date();
    if ((date.getFullYear() == today.getFullYear()) &&
        (date.getMonth() == today.getMonth()) &&
        (date.getDate() == today.getDate())) {
        return qsTr("Today");
    }

    var yesterday = new Date();
    yesterday.setDate(today.getDate() - 1);
    if ((date.getFullYear() == yesterday.getFullYear()) &&
        (date.getMonth() == yesterday.getMonth()) &&
        (date.getDate() == yesterday.getDate())) {
        return qsTr("Yesterday");
    }

    return Qt.formatDate(date);
}

function humanReadableTime(timestr) {
    var time;
    if (typeof(timestr) == "Date")
        time = timestr;
    else
        time = new Date(timestr);

    return humanReadableDate(time) + " " + Qt.formatTime(time);
}

function playbackLength(seconds) {
    var min, sec, length;

    min = Math.floor(seconds/60);
    sec = seconds % 60;

    if(sec < 10)
        length = min + ":0" + sec;
    else
        length = min + ":" + sec;

    return length;
}
