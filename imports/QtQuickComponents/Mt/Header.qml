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
import "Style"
import QtQuickComponents.Mt.Theme 1.0
import "private"        // ActivationGroup

/*!
    \qmlclass QtQuickComponents.Mt::Header
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation

    An Item which can contain \l{Menu}s (which drop down when "activated")
    and \l{ToolIcon}s (actions which do something when clicked).
    The Header expands to fit its children, so you should anchor the top of
    your content to the Header's bottom to get the behavior of shrinking
    the content downwards when any menu is opened.
*/
ActivationGroup {
    id: header

    // ----------------------------------------------------
    // Public API

    /*!
        Title string to show if there is no FilterMenu.
    */
    property string title: ""

    /*!
        \qmlproperty bool QtQuickComponents.Mt::Header::titleTextVisible
        The FilterMenu uses this alias to set the title text
        invisible when it is instantiated.
     */
    property alias titleTextVisible: titleText.visible

    // ----------------------------------------------------
    // reinitialization of existing properties

    width: parent.width
    height: childrenRect.height

    // ----------------------------------------------------
    // implementation

    /*! \internal */
    property Style itemStyle: FilterMenuItemStyle {}

    /*! \internal */
    property Style menuStyle: FilterMenuStyle {}

    /*! \internal */
    property string __headerType

    /*! \internal \readonly
        How wide is the potential titleText, regardless of whether it is
        visible or not?  This is for the benefit of FilterMenu, whose
        current selection has to fit in this space too.
    */
    property alias __titleTextWidth: titleText.width

    /*
        This would not be necessary if every app either had a FilterMenu,
        or was responsible for clipping its own content not to go into the Header.
        Nevertheless it's been requested repeatedly.
    */
    Rectangle {
        id: opaquifier
        color: Theme.backgroundColor
        width: parent.width
        height: menuStyle.collapsedHeight
    }

    Text {
        id: titleText
        elide: Text.ElideRight
        font.family : itemStyle.fontFamily
        font.pixelSize : itemStyle.fontPixelSize
        font.weight: itemStyle.fontWeight
        anchors.top: parent.top
        anchors.topMargin: menuStyle.topMargin
        anchors.left: parent.left
        anchors.leftMargin: menuStyle.leftMargin
        color: menuStyle.itemTextColor
        text: header.title
    }

    onChildrenChanged: {
        var previousTool = false;
        for (var i = children.length - 1; i >= 0; --i) {
            var child = children[i];
            // Make the ToolIcons taller to fit the Header, and anchor them
            // appropriately (we assume anything with a "checkable" property
            // is a ToolIcon, since there is no actual object ID property)
            if (child.checkable != undefined) {
                child.height = menuStyle.collapsedHeight;
                if (previousTool)
                    child.anchors.right = previousTool.left
                else
                    child.anchors.right = header.right
                previousTool = child
            }
            // Any menu's activator, if it exists, is a ToolIcon which needs
            // to be checkable so we can have it stay "checked" while
            // the menu is activated
            if (child.activator != undefined)
                child.activator.checkable = true;
        }
        if (previousTool) {
            // Because we iterated backwards, the leftmost ToolIcon should be
            // the last one.  Anchor the title text to it so that it elides properly.
            titleText.anchors.right = previousTool.left
            // ToolIcons are quite wide now, but we can let the titleText get
            // a bit closer than another icon would be able to get.  Otherwise
            // there can be more eliding that is really necessary.
            titleText.anchors.rightMargin = (16 - previousTool.width) / 2
        }
    }
}
