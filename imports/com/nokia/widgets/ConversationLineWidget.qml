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
// Author: Christian Kramer <ext.christian1.kramer@nokia.com>

import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import QtQuickComponents.Mt.Theme 1.0

import "DbFunctions.js" as DB
import "base"

BaseBucketWidget {
    id: root

    anchors {
        left: parent.left
        right: parent.right
    }

    icon: Qt.resolvedUrl("images/conversation.png")

    property int contentMargin: 3
    property int contentSpacing: 3

    //FIXME: no Conversation Query available yet
   /* dataObject: {
                "_type" : "com.nokia.mp.messaging.Conversation",
                "_owner": "com.nokia.messaging",
                "messages" : [
                    {  "_type":"com.nokia.mp.messaging.TextMessage",
                        "_owner": "com.nokia.messaging",
                        "count" : "1",
                        "status": "Read",
                        "direction": "sent",
                        "sentDateTime": "2011-04-22T13:01:20Z",
                        "body": { "text": "TestTest1", "preview": "Test" } },

                    {  "_type":"com.nokia.mp.messaging.TextMessage",
                        "_owner": "com.nokia.messaging",
                        "count" : "2",
                        "status": "Read",
                        "direction": "received",
                        "sentDateTime": "2011-04-22T13:02:20Z",
                        "body": { "text": "TestTest2", "preview": "Test" } },

                    {   "_type":"com.nokia.mp.messaging.TextMessage",
                        "_owner": "com.nokia.messaging",
                        "count" : "3",
                        "status": "Read",
                        "direction": "sent",
                        "sentDateTime": "2011-04-22T13:03:20Z",
                        "body": { "text": "TestTest3", "preview": "Test" } } ]
    }*/

    content: ListView {
        id: listView

        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            margins: contentMargin
        }

        height: childrenRect.height

        interactive: false

        model: dataObject.messages
        delegate: conversationDelegate
        snapMode: ListView.NoSnap

        Rectangle {
            color: "green"
            opacity: 0.5
            border.color: "black"
            anchors.fill: parent
            border.width: 5
        }
    }

    Component {
        id: conversationDelegate
        TextMessageLineWidget {

            icon: ""
            dataObject: modelData
            index: model.index // N9 port: "index: index" is its own property now
            hasParent: true
            anchors {
                left: parent.left
                right: parent.right
            }            


        }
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

}
