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
import QtQuickComponents.Mt 1.0
import "Style"
import "private"

/*!
    \qmlclass ToolBar
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \brief ToolBar is a bottom bar used by \l{Page}{Pages}.
    \since 1.0

    ToolBar is a bottom bar used by \l{Page}{Pages}, and can include
    actions, tab icons, menus, etc. They are typically owned by a Page, but will be
    reparented out of the page (and into a PageContainer) when the page is pushed to
    a PageStack. One toolbar can be shared among several pages, but if two subsequent
    pages in a page stack share the same toolbar, any transitioning animation on toolbar
    will be told to complete immediatly.
*/

Item {
    id: root

    /*! If set, the background of the toolbar will get a translucent
        look (so the page behind will show through), and the \l{ToolBar::effectiveHeight}{effectiveHeight}
        will be \c 0, meaning that the height of the toolbar should not be taken into consideration
        when determining the size of the correspondig page */
    property bool translucent: false
    /*! \a showToolBar controls the location of the toolbar on screen, and is not the
        same as property \a visible (\a visible is automatically controlled
        by PageStack, so its usage should therefore be avoided). Set \a showToolBar to \c false to animate
        the toolbar out of the screen, and to \c true again to animate it back in.
        \l{ToolBar::effectiveHeight}{effectiveHeight} will be \c 0 when \a showToolBar is \c false. */
    property bool showToolBar: true
    /*! This property describes the height of the toolbar that should be used when
        deciding the geometry of the page that owns the toolbar.
        \sa showToolBar, translucent
    */
    property real effectiveHeight: (translucent || _toolBarHiddenByAnimation) ? 0 : height

    /*!
      \internal

      The ToolBar orientation. This will reflect \l{Page::orientation}{Page.orientation}.
      Can have one of the following values:
      \list
      \o \l PageOrientation.Automatic - Follow the orientation in \l ApplicationWindow
      \o \l PageOrientation.LockPortrait - Lock orientation to portrait mode
      \o \l PageOrientation.LockLandscape - Lock orientation to landscape mode
      \o \l PageOrientation.LockPrevious - Lock orientation to the same as the previous page
      \endlist
      Read-only.
    */
    property int orientation: PageOrientation.Automatic
    /*! \internal */
    property ToolBarStyle style: ToolBarStyle {}

    /*!
      The ToolBar \l OptionMenu
    */
    property OptionMenu optionMenu

    /********* PRIVATE API *********/

    width: parent ? parent.width : 0
    height: style.toolbarHeight
    visible: false
    property PageStack pageStack: null
    property int pageStackIndex: -1

    /*! \internal Controlled by animations indirectly through Page */
    property bool _toolBarHiddenByAnimation: false
    /*! \internal */
    default property alias data: layout.data
    /*! \internal */
    property string __toolBarType

    Component {
        id: opaqueToolbar
        BorderImage {
            source: style.background
            anchors.topMargin: -style.dropShadowHeight
            border.top: style.dropShadowHeight
        }
    }

    Component {
        id: transToolbar
        Rectangle {
            height: style.toolbarHeight
            color: Qt.rgba(0.15, 0.15, 0.15, 0.8)
        }
    }

    Loader {
        anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
        sourceComponent: translucent ? transToolbar : opaqueToolbar
    }

    ToolBarLayout {
        id: layout
    }

    onParentChanged: {
        if (optionMenu) {
            // OptionMenu must temporarily have a parent which it can
            // follow upwards to the ApplicationWindow.
            if (!optionMenu.parent)
                optionMenu.parent = root;
            // Now it can try to reparent itself.
            optionMenu.reparentIfNecessary();
            // put the option menu "activator" icon into the toolbar
            optionMenu.activator.parent = layout.__contentItem;
        }
    }

    /*! \internal */
    onShowToolBarChanged: {
        // If this toolbar is the current
        // toolbar, tell PageStack to animate it now:
        if (pageStack && pageStack.depth-1 === pageStackIndex)
            pageStack._showToolBar(showToolBar, false)
    }

    /*! \internal Called from PageContainer when the topmost page
        on the page stack changed its toolbar after it was pushed.
        The problem we need to address is that the toolbar has therefore
        not received any synchronization callbacks from the animations */
    function _onReparentedIntoPageContainerLate()
    {
        orientation = pageStack.containerOrientationHint
        pageStack._showToolBar(showToolBar, true)
    }

    /********* DEPRECATED API *********/

    /*! \internal \deprecated */
    property Item toolsDeprecated
    /*! \internal \deprecated */
    property int status: PageStatus.Inactive
    /*! \internal */
    onStatusChanged: {
        if (toolsDeprecated && status >= PageStatus.Activating) {
            toolsDeprecated.parent = root
            toolsDeprecated.visible = true
        }
    }


}
