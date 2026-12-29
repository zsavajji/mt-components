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

import "arg.js" as Arg
import "base"

BaseLineWidget {
    id: root

    title: dataObject.name.displayName
    subtitle: (dataObject.phoneNumbers !== undefined) && (dataObject.phoneNumbers.length >= 1) ? qsTr("Phone: %1").arg(dataObject.phoneNumbers[0].value) : qsTr("E-mail: %1").arg(dataObject.emails[0].value)

    icon: {
        if ((dataObject.contactDetails !== undefined) && (dataObject.contactDetails.photoUrl !== undefined) && (dataObject.contactDetails.photoUrl !== ""))
            return dataObject.contactDetails.photoUrl;
        else
            return Qt.resolvedUrl("images/contact.png");
    }
    shortcut: Qt.resolvedUrl("images/cont_card_detail_call.png")

    onDefaultClickAction: {
        nokia.launchWithUrl("com.nokia.contacts", dataObject._uuid);
    }
    onDefaultShortcutAction: {
        console.log("Call " + dataObject.name.firstName + " " + dataObject.name.lastName + ": " + dataObject.phoneNumbers[0].value)
        nokia.launchWithUrl("com.nokia.call", dataObject.phoneNumbers[0].value)
    }
}
