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

BaseTileWidget {
    id: root

    image: {
        if ((dataObject.contactDetails !== undefined) && (dataObject.contactDetails.photoUrl !== undefined) && (dataObject.contactDetails.photoUrl !== ""))
            return dataObject.contactDetails.photoUrl;
        else
            return Qt.resolvedUrl("images/contact.png");
    }
    title: dataObject.name.displayName
    // TODO: Make translatable
    subtitle: {
        if ((dataObject.phoneNumbers !== undefined) && (dataObject.phoneNumbers.length >= 1))
            return "%1".arg(dataObject.phoneNumbers[0].value);
        else if ((dataObject.emails !== undefined) && (dataObject.emails.length >= 1))
            return "%1".arg(dataObject.emails[0].value);
        else
            return "No contacts"
    }

    onDefaultClickAction: {
        nokia.launchWithUrl("com.nokia.contacts", dataObject._uuid);
    }
}
