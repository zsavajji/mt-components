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
// Owner: Mariana Isac; Creation date: 19.07.2011

import "Utils.js" as Utils
import "arg.js" as Arg
import "base"

BaseLineWidget {
    id: root

    title: dataObject.displayName
    time: Utils.humanReadableTime(dataObject.startDateTime);
//    text: qsTr("State: <b>%1</b>").arg(dataObject.state)

    icon: Qt.resolvedUrl("images/calendar_icon.png")
    shortcut: Qt.resolvedUrl("images/settings.png")

    onDefaultClickAction: {
        nokia.launchWithUrl("com.nokia.calendar", dataObject._uuid);
    }
    onDefaultShortcutAction: {
        // TODO: Action not yet defined
        nokia.launchWithUrl("com.nokia.calendar", dataObject._uuid)
    }
}
