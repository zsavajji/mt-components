/*******************************************************************************
**
** Copyright © 2011 Nokia Corporation and/or its subsidiary(-ies).
** All rights reserved.
** Contact:  Nokia Corporation (qt-info@nokia.com)
**
** This file is part of Qt Quick components
**
** This software, including documentation, is protected by copyright controlled
** by Nokia Corporation.  All rights reserved.  Copying, including reproducing,
** storing, adapting or translating, any or all of this material requires prior
** written consent of Nokia Corporation.  This material also contains
** confidential information which may not be disclosed to others without the
** prior written consent of Nokia.
**
*******************************************************************************/
import QtQuick 2.0
import "../private/ImageProvider.js" as ImageProvider

Style {
    // Background
    property string background: ImageProvider.toImageUrl("qgm_toolbar_background_" + themeString)
    property int dropShadowHeight: 3
    property string backgroundColor: "#262626"
// TODO: add back once orientation changes is in
//            ((screen.orientation == Screen.Portrait || screen.orientation == Screen.PortraitInverted) ? "portrait" : "landscape") +
//            __invertedString + "-background"

    property int visibilityTransitionDuration: 500
    property int contentTransitionDuration: 500
    property int toolbarHeight: 48
}
