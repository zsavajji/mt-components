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
// Owner: Mariana Isac; date: 21.07.2011

import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import QtQuickComponents.Mt.Theme 1.0

import "Utils.js" as Utils
import "arg.js" as Arg
import "base"

BaseBucketWidget {
    id: root

    title: dataObject.displayName;
    subtitle: qsTr("Taken: %1").arg(Utils.humanReadableTime(dataObject.createdDateTime));

    content: Item {
        id: contentItem

        property int _columns: 3

        // Image urls from JSON database ...
        property variant imageUrls: [root.dataObject.url, "/opt/mt/applications/4ba90236-2dd3-415a-a555-ba229212e4ec/images/gallery/1.png"
        //    , "/opt/mt/applications/4ba90236-2dd3-415a-a555-ba229212e4ec/images/gallery/2.png"
        //    , "/opt/mt/applications/4ba90236-2dd3-415a-a555-ba229212e4ec/images/gallery/1.png"
        //    , "/opt/mt/applications/4ba90236-2dd3-415a-a555-ba229212e4ec/images/gallery/2.png"
        ]

        property int scale: imageUrls.length < _columns ? imageUrls.length : _columns

        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
            //margins: 10
        }

        height: childrenRect.height + 5

        Grid {            
            columns: contentItem._columns
            spacing: 5

            Repeater {
                model: contentItem.imageUrls
                delegate: Component {
                    Image {
                        width: contentItem.width / contentItem.scale
                        height: contentItem.width / contentItem.scale
                        fillMode: Image.PreserveAspectCrop
                        source: modelData
                    }
                }
            }

        }

    }


    icon: root.dataObject.url

    onDefaultClickAction: {
        nokia.launchWithUrl("com.nokia.gallery", dataObject._uuid, null);
    }
}
