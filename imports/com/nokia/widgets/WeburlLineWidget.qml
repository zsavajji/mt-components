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
// Author: Thomas Kaspar <thomas.kaspar@nokia.com>
// Author: Oleksii Serdiuk <oleksii.serdiuk@nokia.com>
// Owner: Mariana Isac; date: 21.07.2011

import "base"

BaseLineWidget {
    id: root

    title: dataObject.title
    subtitle: dataObject.url

    icon: Qt.resolvedUrl("images/webbrowser.png")

    onDefaultClickAction: {
        nokia.launchWithUrl("qmlbrowser", dataObject.url, {"search": ""});
    }
}


