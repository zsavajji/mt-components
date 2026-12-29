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
    \qmlclass Tab
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \brief A tab is a root child item inside a \l{TabsPage}
    \since 1.0

    Tab represents a tab inside a TabsPage. Only one tab will be active at a time, but
    each tab has as an internal \l{PageStack} that can be used for drill-down navigation.
    \l{Page}{Pages} pushed onto this stack is not supposed to have a \l{ToolBar}, as the
    toolbar for the TabsPage itself should stay visible while being active.
    Each tab will by default not load any pages into memory before the Tab is
    about to enter the screen. If the user is flicking, \l{Tab::initialPage}{initialPage}
    will be loaded when \l{Tab::statusLimit}{statusLimit} becomes \c PageStatus.Activating, which
    happends just before the tab slides into view. If needed (to e.g enable more smooth
    flicking), a tab can be told to load immediatly when parent TabsPage is created by specifying
    \l{Tab::loadOnCompleted}{loadOnCompleted}.

    Example:

    \code
    TabsPage {
        id: tabsPage
        Tab {
            initialPage: Qt.resolvedUrl("MyPage1.qml")
            iconSource: "tabIcon1"
        }
        Tab {
            id: tab2
            initialPage: Qt.resolvedUrl("MyPage2.qml")
            iconId: "tabIcon2"
            Connections {
                target: tab2.currentPage
                onStatusChanged: print(tab2.currentPage.status)
            }
        }
        Tab {
            initialPage: myComponent
            iconId: "tabIcon3"
            loadOnCompleted: true
            onLoadedChanged: if (loaded) currentPage.color = "red"
        }
        Tab {
            initialPage: {"page" : Qt.resolvedUrl("MyPage3.qml"), "properties" : {"color" : "red"}}
            iconSource: "tabIcon4"
        }
    }
    \endcode

    Refer to TabsPage for more documentation.
*/

Item {
    id: root

    /*! This property points to the first page that will be shown in the tab (i.e pushed
        to the internal page stack) when the tab is told to \l{Tab::loadOnCompleted}{load}.
        I.e it can contain the same values as the first argument for
        \l{PageStack::push()}{PageStack.push()}.

        Examples:

        \list
        \o initialPage: Qt.resolvedUrl("MyPage.qml")
        \o initialPage: myItem
        \o initialPage: myComponent
        \o initialPage: {"page" : Qt.resolvedUrl("MyPage.qml"), "properties" : {"color" : "red"}}
        \endlist
    */
    property variant initialPage

    /*! This property is the index of the tab inside a tabsPage, so that e.g.
        \l{TabsPage::getTab()}{tabsPage.getTab(tabIndex)} will return the tab itself.
        Note that this property is not initialized before tabsPage has a status equal
        to \c PageStatus.Activating or \c PageStatus.Active */
    property int tabIndex

    /*!
        This property describes the source path of the icon to be used. Usually it's
        better to set an \l{Tab::iconId}{iconId}, because the standard icons change as
        they get checked, pressed or released. When using an \a iconSource, the icon
        will stay the same.

        If \a iconId is set, \a iconId will be used instead of \a iconSource.

        \sa iconId
    */
    property url iconSource

    /*! Id of the icon used to represent the tab inside a \l{TabBar}. */
    property string iconId

    /*! This property points to the tabsPage that the tab is in. Note that this property
        is not initialized before tabsPage has a status equal to PageStatus.Activating
        or PageStatus.Active */
    property TabsPage tabsPage

    /*! A tab is lazy loaded by default, which means that it will not load initalPage
        into memory before the tab is about to be visible (\l{Tab::statusLimit}{statusLimit}
        == \c PageStatus.Activating).
        If the tab needs to load sooner (when TabsPage becomes the active page on screen), set
        loadOnCompleted to \c true */
    property bool loadOnCompleted: false

    /*! This property is set to true once initalPage is loaded into memory (i.e pushed to the internal
        page stack). See also loadOnCompleted. */
    property bool loaded: false

    /*! Each tab inside a TabsPage has its own internal page stack. You can push, pop and access
        this stack in the same fashion as with the main page stack found in ApplicationWindow. All
        stacks are independent of each other, each keeping its own separate history. Pages pushed
        to a stack inside a tab cannot change the toolbar, as the toolbar belongs to the tabsPage
        itself (to always enable navigation between the tabs). If you need your page to change the
        toolbar, you probably want to push the page onto the root page stack in ApplicationWindow
        instead (accessible through e.g \l{Page::pageStack}{tabsPage.pageStack}). */
    property alias pageStack: pageStack

    /*! This property is an alias for \l{PageStack::currentPage}{pageStack.currentPage}, and points
        the the page currently visible inside the tab */
    property alias currentPage: pageStack.currentPage

    /*! This property describes the maximum state a page inside the tab can be in, which
        will be limited to \l{Page::status}{TabsPage.status}, but also the flicking
        state of the tab itself. E.g. if a tab is being flicked out of view, statusLimit will be set to
        \c PageStatus.Deactivating, and the current page inside the tab will be either
        \c PageStatus.Deactivating or \c PageStatus.Inactive, but never \c PageStatus.Activating
        or \c PageStatus.Active. If \l{Page::status}{TabsPage.status} ===
        \c{PageStatus.Inactive}, all pages inside the tab will be \c{PageStatus.Inactive}.
        In most cases, you should not need to access statusLimit. Consider
        using \l{currentPage}{currentPage.status} instead.
     */
    property int statusLimit: PageStatus.Inactive // READ-ONLY

    /*! A tabs visibility is controlled by TabsPage. A tab is told to hide when its content
        (i.e currentPage) moves out of screen (e.g as a result of the user flicking). */
    visible: false

    // ********** PRIVATE API **********

    anchors.fill: parent

    /*! \internal */
    function load()
    {
        if (loaded)
            return

        pageStack.globalProperties = {"tab" : root}

        if (initialPage)
            pageStack.push(initialPage)
        loaded = true
    }

   /*!
        Emitted when statusLimit changes.  If the Page is Activating or Active
        it will also result in loading the Page properties

        \internal
    */
    onStatusLimitChanged: {
        if (loaded === false) {
            if (statusLimit >= PageStatus.Activating)
                load()
            else
                return
        }

        // Ensure that pageStack does not grant status to its
        // pages that is in conflict with the overall status of the tab:
        pageStack.statusLimit = statusLimit

        // handle visibility:
        switch (statusLimit) {
            case PageStatus.Activating:
            case PageStatus.Active:
            case PageStatus.Deactivating:
                visible = true
                break
            default:
                visible = false
                break
        }
    }

    PageStack {
        id: pageStack
        anchors.fill: parent
        statusLimit: PageStatus.Inactive
        animations: PageAnimations {}
    }
}
