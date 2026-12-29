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

import "Utils.js" as Utils
import "base"

BaseTileWidget {
    id: root

    image: root.dataObject.thumbnails.length > 0 ? root.dataObject.thumbnails[0] : Qt.resolvedUrl("images/default_video_image.png")
    title: dataObject.displayName
    subtitle: root.dataObject.length //Utils.humanReadableDate(dataObject.lastPlayedDateTime)

    onDefaultClickAction: {
        nokia.launchWithUrl("com.nokia.gallery", dataObject._uuid, null);
    }
}
