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

/*!
    \qmlclass QtQuickComponents.Mt::BackIcon
    \inherits ToolIcon
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \brief A clickable icon representing a back action in a toolbar.
    \since 1.0

    Notice that BackIcon is laid out differently than a normal ToolIcon.
    BackIcon also sets the appropriate iconId by default. BackIcon must
    be added as a child (or a grandchild) of a Page or a ToolBar.

    \sa ToolBar
*/

ToolIcon {
    id: backIcon

    iconId: "back"

    /*! Go one page back. This means popping off \l{PageStack::currentPage}{currentPage} on
        the PageStack. If the current page is a TabsPage, and the PageStack of the current
        Tab has more than one page, the Tab's PageStack will be popped instead. */
    function navigateBack()
    {
        var ps = _resolvePageStack()
        if (ps)
            ps.pop()
    }

    /*! returns \c true if it is possible to go one page back.
        \sa navigateBack() */
    function canNavigateBack()
    {
        var ps = _resolvePageStack()
        return ps && ps.depth > 1
    }

    // ********** PRIVATE API **********

    /*! \internal */
    property bool __isBackIcon: true

    /*! \internal */
    onClicked: navigateBack()

    /*! \internal */
    function _resolvePageStack()
    {
        if (!pageStack)
            return null
        var page = pageStack.currentPage
        if (page.hasOwnProperty("currentTabIndex")) {
            var ps = page.getTab(page.currentTabIndex).pageStack
            if (ps && ps.depth > 1)
                return ps
        }
        return pageStack
    }
}
