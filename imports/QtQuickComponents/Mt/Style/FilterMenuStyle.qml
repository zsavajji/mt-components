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
import QtQuickComponents.Mt.Theme 1.0
import "../private/ImageProvider.js" as ImageProvider

MenuStyle {
    property string indicatorIcon: ImageProvider.toImageUrl("qgm_header_arrow_" + themeString)
    topRule: ""
    bottomRule: ImageProvider.toImageUrl("qgm_header_filtermenu_shadow_" + themeString)
    deactivatedBackground: Theme.backgroundColor
    activatedBackground: Theme.accentColor
    // What color to use on a dual-menu page for the text of a menu
    // which is next to another activated menu
    property color adjacentActivatedForeground: "#77bfff"
    maxHeight: 284
    property real textToIconSpacing: 8
    leftMargin: 11
    rightMargin: 11
    topMargin: 11
    ruleLeftMargin: 0
    ruleRightMargin: 0
    /*!
        How much of the Header is one FilterMenu's excessively-wide current
        selection allowed to occupy?  (If it's wider than this it will be elided.)
    */
    property real widthFractionLimit: 0.5
}
