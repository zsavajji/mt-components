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
// Author: Oleksii Serdiuk <oleksii.serdiuk@nokia.com>

import QtQuick 2.0
import "DbFunctions.js" as DB
import "base"

/**
  * ApplicationLineWidget dislays the application icon + application name
  * Settings shortcut on right hand side is only visible if application specific settings available
  * User tapping settings shortcut opens the application specific settings
  * Current implementation status, missing features (TODO items):
  *   Subtitle shall show the application filesize - not yet implemented
  *   Db query whether app settings available is performed whenever user scrolls - should be optimized
  *   Settings icon from toolkit not available yet, dummy icon used instead
  *   Tapping the settings shortcut opens only the settings application (instead the apps specific settings)
  */

BaseLineWidget {
    id: root

    title: dataObject.displayName
    //% "Application"
    //: Application type in subtitle
    //~ loc-layout_id layout=qln_widget_subtitle;wmax=320
    //    baseSubtitle: qsTrId("qtn_widget_subtitle_application")
    subtitle: "Application"
    //TODO add filesize when available

    icon: dataObject.iconPath

    onDataObjectChanged: {
        DB.checkSettings(jsondb, dataObject.identifier, function(hasSettings) {
                             if (hasSettings)
                                 shortcut = Qt.resolvedUrl("images/settings.png");
                         });
    }

    onDefaultClickAction: {
        nokia.launch(dataObject.identifier);
    }
    onDefaultShortcutAction: {
        //TODO open to app specific settings when available
        nokia.launch("com.nokia.settings", dataObject.identifier);
    }
}
