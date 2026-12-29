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

Style {
    property int titleSize: Theme.fontSizeExtraLarge
    property int titleWeight: Font.Light
    property color titleColor: Theme.foregroundColor

    property int subtitleSize: Theme.fontSizeSmall
    property int subtitleWeight: Font.Normal
    property color subtitleColor: Theme.foregroundColor
    property int subtitleHeight: 18

    property int textSize: Theme.fontSizeSmall
    property int textWeight: Font.Normal
    property color textColor: theme == Theme.Light ? "#666666" : "#999999"

    property int iconSize: Theme.iconSizeLarge
    property int thumbnailSize: 48

    property int horizontalMargin: 10
    property int textTopMargin: 12
    property int textLeftMargin: 0
    property int textRightMargin: 0
    property int verticalMargin: 12
    property int iconMargin: 10
    property int thumbnailMargin: 8

    // Positionning helper properties
    property real titleBaselineOffset: verticalMargin + labels.anchorOffset
    property real subtitleBaselineOffset: titleBaselineOffset + subtitleHeight
    property real titlesVerticalCenterOffset: verticalMargin + (labels.onlyTitleVisible ? labels.height : (labels.anchorOffset + subtitleHeight)) / 2.0
}
