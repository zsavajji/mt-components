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

BaseLineWidget {
    id: root

    title: dataObject.value.contacts[0].name.displayName
    subtitle: (dataObject.value.contacts[0].phoneNumbers !== undefined) && (dataObject.value.contacts[0].phoneNumbers.length >= 1) ? qsTr("Phone: %1").arg(dataObject.value.contacts[0].phoneNumber.value) : qsTr("E-mail: %1").arg(dataObject.value.contacts[0].email.value)

    icon: dataObject.value.contacts[0].photoUrl || Qt.resolvedUrl("images/contact.png")
    shortcut: Qt.resolvedUrl("images/call_button.png")

//    Label {
//        id: initials; objectName: "initials"
//        anchors.centerIn: initialsBackground
//        text: {
//            // TBD: precalculate in a View
//            if (dataObject.value.label && dataObject.value.label.length > 0) {
//                if (dataObject.value.label.length > 1) {
//                    return dataObject.value.label[0].charAt(0) + dataObject.value.label[1].charAt(0)
//                } else {
//                    return dataObject.value.label[0].substring(0,2)
//                }
//            }
//            return ""
//        }
//        visible: !dataObject.value.photoUrl
//    }

//    Component.onCompleted: {
//        console.debug(JSON.stringify(dataObject));
//    }
}
