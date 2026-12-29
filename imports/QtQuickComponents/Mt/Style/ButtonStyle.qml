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
    id: buttonStyle

    // Font
    property string fontFamily: Theme.fontFamilyBold
    property int fontPixelSize: Theme.fontSizeSmall
    property int fontCapitalization: Font.AllUppercase
    property int fontWeight: Font.Bold

    // Text Color
    property color textColor: Theme.backgroundColor
    property color textColorPressed: Theme.backgroundColor
    property color textColorDisabled: Theme.backgroundColor
    property color textColorChecked: Theme.backgroundColor

    // XXX deprecated properties, dont use these
    property color pressedTextColor: textColorPressed
    property color disabledTextColor: textColorDisabled
    property color checkedTextColor: textColorChecked

    // Dimensions
    property int buttonWidthLarge: 287
    property int buttonWidthMedium: 211
    property int buttonWidthSmall: 138
    property int buttonHeight: 36

    // Margins
    property int contentMargin: 24
    property int contentSpacing: 4
    property int backgroundMarginRight: 13
    property int backgroundMarginLeft: 13
    property int backgroundMarginTop: 13
    property int backgroundMarginBottom: 14

    // Row metrics
    property int buttonRowSpacing: 2
    property int buttonRowLeftMargin: 0 // (17 in ToolBarLayout)
    property int buttonRowRightMargin: 0 // (16 in ToolBarLayout)

    /* The position property can take one of the following values:

        [_row_left] [_row_center] [_row_right]

     */
    property string position

    property bool colorizeEnabled: true

    property string background: ImageProvider.toImageUrl("qgm_button_background" + position + "_" + themeString)

    property string backgroundPressed: ImageProvider.toImageUrl("qgm_button_background" + position + "_pressed_" + themeString)
    property string backgroundDisabled: ImageProvider.toImageUrl("qgm_button_background" + position + "_disabled_" + themeString)
    property string backgroundChecked: ImageProvider.toImageUrl("qgm_button_background" + position + "_selected_" + themeString)
    property string backgroundCheckedDisabled: ImageProvider.toImageUrl("qgm_button_background" + position + "_selected_disabled_" + themeString)
    property string backgroundHighlighted: ImageProvider.toImageUrl("qgm_button_background" + position + "_highlighted_" + themeString)

    // XXX deprecated properties, dont use these
    property alias pressedBackground: buttonStyle.backgroundPressed
    property alias disabledBackground: buttonStyle.backgroundDisabled
    property alias checkedBackground: buttonStyle.backgroundChecked
    property alias checkedDisabledBackground: buttonStyle.backgroundCheckedDisabled
    property alias highlightedBackground: buttonStyle.backgroundHighlighted
}
