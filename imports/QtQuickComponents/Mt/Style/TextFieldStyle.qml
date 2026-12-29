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

Style {
    id: textFieldStyle

    property string textFontFamily: Theme.fontFamilyLight
    property int textFontPixelSize: Theme.fontSizeLarge
    property color textColor: Theme.foregroundColor
    property color selectedTextColor: Theme.foregroundColor
    property color selectionColor: Qt.rgba(Theme.accentColor.r, Theme.accentColor.g, Theme.accentColor.b, 0.5)
    property color promptTextColor: theme == Theme.Light ? "#808080" : "#e5e5e5"
    property color disabledTextColor: theme == Theme.Light ? "#d8d8d8" : "#4d4d4d"

    property url background: ImageProvider.toImageUrl("qgm_textfield_background_" + themeString)
    property url backgroundFocused: ImageProvider.toImageUrl("qgm_textfield_background_selected_" + themeString)
    property url backgroundDisabled: ImageProvider.toImageUrl("qgm_textfield_background_disabled_" + themeString)
    property url backgroundError: ImageProvider.toImageUrl("qgm_textfield_background_selected_" + themeString)
    property real backgroundCornerMargin: 8

    // XXX deprecated properties, dont use these
    property alias backgroundSelected: textFieldStyle.backgroundFocused

    property real paddingLeft: 0
    property real paddingRight: 0

    property real baselineOffset: 2
    property real defaultWidth: 250

    property real viewScrollMarginLeft: 20
    property real viewScrollMarginRight: 20
    property real viewScrollMarginTop: 20
    property real viewScrollMarginBottom: 20
}
