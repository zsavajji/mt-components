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
    id: root

    /*!
        Font family.  We want a light font actually, but that's set by fontWeight
        rather than fontFamily.  And fontWeight is not in the Theme (yet).
    */
    property string fontFamily: Theme.fontFamilyRegular

    /*!
        OptionMenu, FilterMenu and ContextMenu all use light weight.
        It can be overridden if there are any exceptions to the rule.
    */
    property int fontWeight: Font.Light

    /*!
        OptionMenu, FilterMenu and ContextMenu all use 20px.
        It can be overridden if there are any exceptions to the rule.
    */
    property int fontPixelSize: Theme.fontSizeExtraLarge

    /*!
        Font weight for the Menu's lastSelectedItem.
        This really only affects the FilterMenu, because other Menu types
        are stateless.
    */
    property int selectedFontWeight: Font.Bold

    /*!
        Color of text within the MenuItem.  In general it should depend on
        whether we have a light or dark theme.
    */
    property color textColor: Theme.foregroundColor

    /*!
        Left margin is 0 by default, because the menu's column of MenuItems
        has its own margin.  It also needs to be possible to line up
        the column of items along a specific offset, so this margin would
        be something extra if it were non-zero.
    */
    property real leftMargin: 0

    /*!
        Right margin is 0 by default, because the menu's column of MenuItems
        has its own right margin.
    */
    property real rightMargin: 0

    /*!
        Set this to center the text.  Of course we could just have the MenuItem
        center its text vertically, but London/DES gave us pixel dimensions
        in the toolkit instead.  In fact, based on the font size, there will be
        an extra 4 pixels of top and bottom padding, so you will get 16 pixels
        from the top of the MenuItem to the top of the text.
    */
    property real topMargin: 12

    /*! \deprecated ignored, because menu items have fixed height
        If we supported word-wrapped, variable-height menu items, then
        having dual margins would make more sense.  But we elide instead.
        So there's no good reason to set both top and bottom margins.
    */
    property real bottomMargin: 12

    /*!
        Total height of a menu item, from the Savvy toolkit, as defined
        for option menu and filter menu.
    */
    property real height: 52

    /*!
        Alignment of text within the MenuItem.
    */
    property int horizontalAlignment: Text.AlignLeft
}
