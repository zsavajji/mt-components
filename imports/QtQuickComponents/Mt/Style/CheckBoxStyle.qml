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
    id: style

    // Background
    property string background: ImageProvider.toImageUrl("qgm_checkbox_background_" + themeString)
    property string backgroundChecked: ImageProvider.toImageUrl("qgm_checkbox_background_selected_" + themeString)
    property string backgroundCheckedDisabled: ImageProvider.toImageUrl("qgm_checkbox_background_selected_disabled_" + themeString)
    property string backgroundPressed: ImageProvider.toImageUrl("qgm_checkbox_background_pressed_" + themeString)
    property string backgroundDisabled: ImageProvider.toImageUrl("qgm_checkbox_background_disabled_" + themeString)

    // XXX deprecated properties, dont use these
    property alias backgroundSelected: style.backgroundChecked
    property alias backgroundSelectedDisabled: style.backgroundCheckedDisabled

    // Mouse area margins
    property int mouseMarginTop: 0
    property int mouseMarginLeft: 0
    property int mouseMarginRight: 0
    property int mouseMarginBottom: 0

    property int elideMode: Text.ElideNone
}
