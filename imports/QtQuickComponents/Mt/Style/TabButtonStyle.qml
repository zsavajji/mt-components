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

ButtonStyle {
    fontCapitalization: Font.MixedCase
    fontPixelSize: Theme.fontSizeMedium
    fontWeight: Font.Normal

    textColor: "#333333"
    textColorPressed: "#333333"
    textColorChecked: Theme.accentColor

    background: ""
    backgroundPressed: ""
    backgroundDisabled: ""
    backgroundChecked: ""
    backgroundCheckedDisabled: ""

    property string indicator: ImageProvider.toImageUrl("qgm_toolbar_indicator_" + themeString)
}
