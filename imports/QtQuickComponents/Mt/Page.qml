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

// The Page item is intended for use as a root item in QML items that make
// up pages to use with the PageStack.

import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import "private/Screen.js" as Screen
import "private"
import "Style"
import QtQuickComponents.Mt.Theme 1.0

/*!
    \qmlclass Page
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \brief A \a Page is the main item pushed onto a PageStack
    \since QtQuickComponents.Mt 1.0

    A \a Page is the main item pushed onto a \l PageStack. It normally contains a discrete
    set of information and interaction elements meant for the user to solve a specific task.
    It contains properties that makes the page blend nicely into the application
    structure, including interaction with toolbars, statusbars, page transitions, orientation,
    and the like. See \l PageStack for more information.

    \qml
    import QtQuickComponents.Mt 1.0

    ApplicationWindow {
       id: app

       initialPage: firstPage

       Page {
          id: firstPage

          Label {
             text: "My first App"
          }
       }
    }
    \endqml
*/

Item {
    id: root

    /*! The toolbar that is shown together with the page.
        Once the page is pushed onto a PageStack, its toolbar will be moved into a
        separate PageContainer (used for animations), geometrically independent of
        the page. So items inside the page should \i not anchor to it. If two subsequent
        pages on a page stack share the same toolbar, any applied toolbar animations
        will be told to complete immediatly. */
    property ToolBar toolBar: null
    /*! Points to the \l{Tab} that contains the page (or more precise, the tab that
        contains the \l{PageStack} that contains the page). If the page is not
        inside a tab, \a tab will be \c null. */
    property Item tab: null
    /*! By default, a page will get resized when the input panel (virtual keyboard)
        opens so that the panel does not end up on top of the page. Set
        \a resizeContentForInputPanel to \c false if this is not wanted. */
    property bool resizeContentForInputPanel: true
    /*! Page' left margin. It will be set with values from the style by default.*/
    property int contentLeftMargin: Theme.pageMargin
    /*! Page' right margin. It will be set with values from the style by default.*/
    property int contentRightMargin: Theme.pageMargin
    /*! Page' top margin. It will be set with values from the style by default.*/
    property int contentTopMargin: 22
    /*! Page' bottom margin. It will be set with values from the style by default.*/
    property int contentBottomMargin: 0

    /*! The orientation supported by the page. This value will be respected by PageStack
        when setting the outer geometery of the page. \a orientationLock can be set to one of
        the following values:
        \list
        \o \c PageOrientation.LockPortrait: The page should always be in portrait mode
        \o \c PageOrientation.LockLandscape: The page should always be in landscape mode
        \o \c PageOrientation.Automatic (default): The page should follow the orientation of the device
        \endlist
        From a page' point of view, a change of orientation will only change its
        \a width and \a height. The actual rotation of the page will happen in a container
        higher up in the parent stack. Note that \l{Page::orientation}{orientation}
        is completely independent of \a orientationLock. The difference between
        \a orientationLock and \a orientation is that the former decides
        the outer geometry of the page, while the latter controls the orientation of
        inner contents. Also, the former is controlled by the page developer, while the latter
        is controlled by the PageStack.
        \sa orientation */
    property int orientationLock: PageOrientation.Automatic

    /*! The actual inner orientation of the page. A page should listen
        for changes to \a orientation if it needs to change internal contents
        according to the orientation of the device. Otherwise, this property
        can be ignored.
        It can have one of the following values:
        \list
        \o \c PageOrientation.LockPortrait: The page is in portrait mode
        \o \c PageOrientation.LockLandscape: The page is in landscape mode
        \o \c PageOrientation.Automatic: \a orientation has not yet been set.
        Note that, for optimization reasons, \a orientation will only be updated when
        the page is visible (\l{Page::status}{Page.status !== PageStatus.Inactive}).
        \endlist
        If a page needs to start internal animations when the orientation changes, it should
        also check the current \l{Page::status}{status} of the page; If the value
        is \c PageStatus.Activating, it means that the page is currently in an orientation
        transition, and internal animations should also start. Otherwise the value will be
        \c PageStatus.Inactive (which means that the page is pushed \l{PageStack::push()}
        {immediatly}, and is just about to enter the screen). In that case, internal
        animations should be skipped. Note that \a orientation will update independently of
        \l{Page::orientationLock}{orientationLock}. Read-only.
        \sa orientationLock */
    property int orientation: PageOrientation.Automatic

    /*! The status of the page. It can have one of the following values:
    \list
    \o \c PageStatus.Inactive: the page is not visible
    \o \c PageStatus.Activating: the page is transitioning into becoming the active page on screen
    \o \c PageStatus.Active: the page is the current active page on screen
    \o \c PageStatus.Deactivating: the page is transitioning into becoming inactive
    \endlist

    Note that a page does not neccessarily go from \c PageStatus.Inactive to
    \c PageStatus.Activating before it becomes \c PageStatus.Active. If a page is pushed
    without any transition (e.g if \a immediate is set to true for
    \l{PageStack::push()} {PageStack.push()}), it can enter \c PageStatus.Active directly.
    Also note that only one page in the application can be \c PageStatus.Active at any
    point, while several pages can be visible (e.g when one page is transitioning in, while another
    is transitioning out).
    Read-only.*/
    property int status: PageStatus.Inactive
    /*! This property contains the \l{PageStack} the page is in. If the page is not inside
        a page stack, \a pageStack will be \c null. */
    property PageStack pageStack: null
    /*! This property contains the index of the page inside \l{pageStack}{PageStack}, so
        that \l{PageStack::get()}{PageStack.get(pageStackIndex)} will
        return the page itself. If \l{Page::pageStack}{pageStack} is \c null, \a pageStackIndex
        will be \c -1. */
    property int pageStackIndex: -1
    /*! Set this property to override the animations used when the
        page is controlled by a \l{PageStack}. \a animations can point
        to any QML object, what matters is that it includes
        properties that follows the correct naming convention described more
        thoroughly in the documentation for \l{PageStack}. If \a animations
        only contains a subset of the possible animations, PageStack will
        search the \l{PageStack::animations}{animations} assigned to itself for the rest. */
    property QtObject animations

    /*!
      The Page title
    */
    property string title: "Page"

    /*!
       The page Header

       \sa Header
    */
    property Item header

    /*! \internal */
    property PageStyle style: PageStyle {}

    // ********* DEPRECATED API *********/

    /*! \internal \deprecated Use \a toolBar instead. */
    property Item tools: null
    /*! \internal \deprecated Use \a tab instead. */
    property bool insideTab: root.tab !== null

    // ********** PRIVATE API **********

    visible: false
    width: (visible && parent) ? parent.width : __prevWidth
    height: (visible && parent) ? parent.height - __pageBottomMargin : __prevHeight

    /*! \internal */
    default property alias contentArea: contentItem.data
    /*! \internal */
    property int __prevWidth: 0
    /*! \internal */
    property int __prevHeight: 0
    /*! \internal */
    property bool __isPage: true
    /*! \internal */
    property bool __setHeaderAnchor: true
    /*! \internal */
    property real __toolBarEffectiveHeight: toolBar ? toolBar.effectiveHeight : 0
    /*! \internal */
    property real __pageBottomMargin: resizeContentForInputPanel ? Math.max(__inputPanelVisibleHeight, __toolBarEffectiveHeight) : __toolBarEffectiveHeight
    /*! \internal */
    signal syncPageWithAnimation(string animationString, bool immediate)

    /*! \internal */
    onWidthChanged: if (visible) __prevWidth = width
    /*! \internal */
    onHeightChanged: if (visible) __prevHeight = height

    anchors {
        // deprecation warnings
        /*! \internal */
        onMarginsChanged: console.log("[Deprecated] setting achors.margins has no effect on Page, use content Left/Right/Bottom/Top margins instead")
        /*! \internal */
        onLeftMarginChanged: console.log("[Deprecated] setting achors.leftMargin has no effect on Page, use Page::contentLeftMargin instead")
        /*! \internal */
        onRightMarginChanged: console.log("[Deprecated] setting achors.rightMargin has no effect on Page, use Page::contentRightMargin instead")
        /*! \internal */
        onTopMarginChanged: console.log("[Deprecated] setting achors.topMargin has no effect on Page, use Page::contentTopMargin instead")
        /*! \internal */
        onBottomMarginChanged: console.log("[Deprecated] setting achors.bottomMargin has no effect on Page, use Page::contentBottomMargin instead")
    }

    /*! \internal */
    onStatusChanged: {
        if (status == PageStatus.Activating) {
            __updateOrientationLock()
        }
    }

    /*! \internal */
    onOrientationLockChanged: {
        if (pageStack && pageStack.currentPage === root)
            __updateOrientationLock()
    }

    /*! \internal */
    onHeaderChanged: if (header) header.parent = root

    Rectangle {
        anchors.fill: parent
        color: style.backgroundColor
        visible: style.backgroundColor != "transparent"
    }

    // N9 port: root, not parent (the same item): Qt 5 re-evaluates these while a popped page is
    // torn down, when parent is already null (TypeErrors on every pop)
    Item {
        id: contentItem
        anchors.top: header && __setHeaderAnchor ? header.bottom : root.top
        anchors.left: root.left
        anchors.right: root.right
        anchors.bottom: root.bottom
        anchors.leftMargin: root.contentLeftMargin
        anchors.rightMargin: root.contentRightMargin
        anchors.topMargin: root.contentTopMargin
        anchors.bottomMargin: root.contentBottomMargin
    }

    /*! \internal */
    function __updateOrientationLock() {
        switch (orientationLock) {
        case PageOrientation.Automatic:
            screen.setAllowedOrientations(Screen.Portrait | Screen.Landscape | Screen.LandscapeInverted);
            break
        case PageOrientation.LockPortrait:
            screen.setAllowedOrientations(Screen.Portrait);
            break
        case PageOrientation.LockLandscape:
            screen.setAllowedOrientations(Screen.Landscape);
            break
        case PageOrientation.LockPrevious:
            // Allowed orientation should be changed to current
            // if previously it was locked, it will remain locked
            // if previously it was not locked, it will be locked to current
            screen.setAllowedOrientations(screen.currentOrientation);
            break
        }
    }

    /*! \internal */
    onSyncPageWithAnimation: {
        switch (animationString) {
            case "showToolBarAnimation":
                if (toolBar)
                    toolBar._toolBarHiddenByAnimation = false
                break
            case "hideToolBarAnimation":
                if (toolBar)
                    toolBar._toolBarHiddenByAnimation = true
                break
            case "landscapeContentAnimation":
                orientation = pageStack.containerOrientationHint
                if (toolBar)
                    toolBar.orientation = orientation
                break
            case "portraitContentAnimation":
                orientation = pageStack.containerOrientationHint
                if (toolBar)
                    toolBar.orientation = orientation
                break
        }
    }
}

