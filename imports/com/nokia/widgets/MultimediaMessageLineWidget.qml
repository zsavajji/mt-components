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
// Author: Oleksii Serdiuk <oleksii.serdiuk@nokia.com>

import "DbFunctions.js" as DB
import "base"

BaseLineWidget {
    id: root

    title: {
        if ((dataObject.direction == "received") && (dataObject.from !== undefined))
            return dataObject.from[0].address;
        else if ((dataObject.direction == "sent") && (dataObject.to !== undefined))
            return dataObject.to[0].address;
        else
            return "Contact not found"; // TODO: Make translatable
    }
    // TODO: Make translatable
    subtitle: (dataObject.subject !== "") ? dataObject.subject : "No subject";
//    text: dataObject.body.preview

    icon: Qt.resolvedUrl("images/conversation.png")
    shortcut: Qt.resolvedUrl("images/send_email_down.png")

    onDataObjectChanged: {
        if ((dataObject.direction == "received") && (dataObject.from !== undefined) && (dataObject.from[0].contactUuid !== undefined))
            DB.loadContactName(jsondb, dataObject.from[0].contactUuid, function (sender) { root.title = sender });
        else if ((dataObject.direction == "sent") && (dataObject.to !== undefined) && (dataObject.to[0].contactUuid !== undefined))
            DB.loadContactName(jsondb, dataObject.to[0].contactUuid, function (sender) { root.title = sender });
    }

    onDefaultClickAction: {
        nokia.launchWithUrl("com.nokia.messaging", dataObject._uuid);
    }
    onDefaultShortcutAction: {
        // TODO: Action not yet defined
        nokia.launchWithUrl("com.nokia.messaging", dataObject._uuid)
    }
}
