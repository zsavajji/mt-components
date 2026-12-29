/****************************************************************************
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
// Owner: Thomas Kaspar; Creation date: 12.09.2011

import QtQuick 2.0
import "Utils.js" as Utils
import "arg.js" as Arg
import "base"

BaseLineWidget {
    id: root

    title: qsTr("<b>%1</b>").arg(dataObject.displayName)
//    subtitle: qsTr("<b>%1</b>").arg(Utils.humanReadableTime(dataObject.startDateTime));

    icon: Qt.resolvedUrl("images/journal.png")
//    shortcut: Qt.resolvedUrl("images/settings.png")

    onDefaultClickAction: {
        console.log("widget clicked")
        var journalParameters = {};
        journalParameters.command = "OPENJOURNAL"
        journalParameters.uuid = dataObject._uuid
        nokia.launchWithUrl("com.nokia.mp.journal", JSON.stringify(journalParameters))
    }
//    onDefaultShortcutAction: {
//        // action not yet defined.
//        console.log("shortcut clicked")
//        nokia.launchWithUrl("com.nokia.calendar", dataObject._uuid)
//    }
}
