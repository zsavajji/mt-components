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

DialogStyle {
    property string titleFontFamily: Theme.fontFamilyRegular
    property int titleFontPixelSize: Theme.fontSizeSmall
    property int titleFontCapitalization: Font.AllUppercase
    property int titleFontWeight: Font.Bold
    property color titleTextColor: Theme.accentColor

    property int titleThumbnailOffset: 1
    property int titleIconOffset: 0
    property int titleTextOffset: 9

    property int titleTopMargin: 6
    property int titleBottomMargin: 12
    property int buttonsTopMargin: 6
    property int buttonsBottomMargin: 6

    property int titleHeight: 18
    property int titleSpacing: 10
}
