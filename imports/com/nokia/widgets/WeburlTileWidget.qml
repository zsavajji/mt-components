/****************************************************************************
**
** This file defines the base horisontal widget. Mainly used in lists.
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

import "base"

BaseTileWidget {
    id: root

    image: Qt.resolvedUrl("images/webbrowser.png")
    title: dataObject.title
    subtitle: dataObject.url

    onDefaultClickAction: {
        nokia.launchWithUrl("qmlbrowser", dataObject.url, {"search": ""});
    }
}


