/****************************************************************************
**
** Copyright (C) 2011 Nokia Corporation and/or its subsidiary(-ies).
** All rights reserved.
**
** This file is part of the Meltemi project, do not distribute
**
****************************************************************************/

import QtQuick 2.0
import "base"
import "arg.js" as Arg

BaseTileWidget {
    id: root

    image: dataObject.value.contacts[0].photoUrl || Qt.resolvedUrl("images/contact.png")
    title: dataObject.value.contacts[0].name.displayName
    subtitle: (dataObject.value.contacts[0].phoneNumbers !== undefined) && (dataObject.value.contacts[0].phoneNumbers.length >= 1) ? dataObject.value.contacts[0].phoneNumber.value : dataObject.value.contacts[0].email.value
}
