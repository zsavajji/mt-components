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

MenuStyle {
    property color activatedBackground: Theme.backgroundColor
    property color deactivatedBackground: Theme.backgroundColor
    property string __optionsDivider: ImageProvider.toImageUrl("qgm_header_options_divider_" + themeString)
    topRule: __optionsDivider
    bottomRule: __optionsDivider
    property int maxHeight: 183
    property int textToIconSpacing: 8
    leftMargin: 11
    rightMargin: 11
    topMargin: 11
}
