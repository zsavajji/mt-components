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
// Author: Michael Stricker <michael.stricker@nokia.com>

import QtQuick 2.0
import "arg.js" as Arg
import "base"

BaseTileWidget {
    id: root

    image: dataObject.iconPath
    title: dataObject.displayName
    //% "Application"
    //: Application type in subtitle
    //~ loc-layout_id layout=qln_widget_subtitle;wmax=320
    //    baseSubtitle: qsTrId("qtn_widget_subtitle_application")
    subtitle: "Application"

    onDefaultClickAction: {
        nokia.launch(dataObject.identifier);
    }
}
