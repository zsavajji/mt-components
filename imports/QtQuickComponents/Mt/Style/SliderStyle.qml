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
import QtQuickComponents.Mt.Theme 1.0

Style {
    // Font
    property string fontFamily: Theme.fontFamilyRegular
    property int fontPixelSize: Theme.fontSizeSmall

    // Color
    property color textColor: "#ffffff"

    // Background
    property string valueBackground: ImageProvider.toImageUrl("qgm_slider_indicator_background_" + themeString)
    property string labelArrowDown: ImageProvider.toImageUrl("qgm_slider_indicator_arrow_" + themeString)
    property string handleBackground: ImageProvider.toImageUrl("qgm_slider_thumb_" + themeString)
    property string handleBackgroundPressed: ImageProvider.toImageUrl("qgm_slider_thumb_pressed_" + themeString)
    property string handleBackgroundDisabled: ImageProvider.toImageUrl("qgm_slider_thumb_disabled_" + themeString)
    property string grooveItemBackground: ImageProvider.toImageUrl("qgm_slider_background_" + themeString)
}
