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

import QtQuick 2.0

import "Utils.js" as Utils
import "DbFunctions.js" as DB
import "base"

BaseLineWidget {
    id: root

    // N9 port: declared. ConversationLineWidget sets them; without a declaration they came from
    // the context (a list delegate's index), and Qt 5 refuses the assignments.
    property int index: 0
    property bool hasParent: false

    title: {
        if ( index != 0 )
            return ""
        else if ((dataObject.direction == "received") && (dataObject.from !== undefined))
            return dataObject.from[0].address;
        else if ((dataObject.direction == "sent") && (dataObject.to !== undefined))
            return dataObject.to[0].address;
        else
            return "Contact not found"; // TODO: Make translatable
    }
    subtitle: dataObject.body.preview

    time: Utils.humanReadableTime(dataObject.sentDateTime)

    icon: Qt.resolvedUrl("images/conversation.png")    

    background: BorderImage {
        id: backgroundImage

        source: ( index == 0 ) ? Qt.resolvedUrl("images/conversation_blue_first.png") :
                                 ( dataObject.direction == "sent" ) ?
                                    Qt.resolvedUrl("images/conversation_grey.png") :
                                    Qt.resolvedUrl("images/conversation_blue.png")
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.topMargin: hasParent ? 0 : 6
        width: hasParent ? contentWidth + 24 : parent.width
        height: contentHeight + 24
        border.left: 15; border.top: 14
        border.right: 15; border.bottom: 14
    }

    onDataObjectChanged: {
        if ((dataObject.direction == "received") && (dataObject.from !== undefined) && (dataObject.from[0].contactUuid !== undefined))
            DB.loadContactName(jsondb, dataObject.from[0].contactUuid, function (sender) { root.title = sender });
        else if ((dataObject.direction == "sent") && (dataObject.to !== undefined) && (dataObject.to[0].contactUuid !== undefined))
            DB.loadContactName(jsondb, dataObject.to[0].contactUuid, function (sender) { root.title = sender });
    }

    onDefaultClickAction: {
        nokia.launchWithUrl("com.nokia.messaging", dataObject._uuid, null);
    }
    onDefaultShortcutAction: {
        // TODO: Action not yet defined
        nokia.launchWithUrl("com.nokia.messaging", dataObject._uuid)
    }
}
