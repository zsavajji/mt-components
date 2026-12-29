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
    \qmlclass TabsPage
    \inherits Page
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \brief TabsPage is a \l{Page} that contains \l{Tab}{Tabs}, which again includes other pages.
    \since 1.0

    \title TabsPage

    TabsPage is a \l{Page} that contains \l{Tab}{Tabs}. To navigate, you can set
    \l{TabsPage::currentTabIndex}{currentTabIndex}, or swipe between the tabs on the screen.

    Each tab inside TabsPage has its own internal page stack (accessible through property
    \l{Tab::pageStack}{pageStack}). You can push, pop and access this stack in the same fashion as with the
    page stack in \l{ApplicationWindow::pageStack}{ApplicationWindow}. All stacks are independent
    of each other, each keeping
    its own separate history. Pages pushed to a stack inside a tab cannot change the toolbar, as
    the toolbar belongs to the tabsPage itself. If you need your page to change the toolbar, you
    probably want to push the page onto the page stack in ApplicationWindow instead
    (accessible through e.g Tab.tabsPage.pageStack).

    As a convenience, each tab has a \l{Tab::initialPage}{initialPage} property. This property can take on the same
    values as first argument to \l{PageStack::push()}{PageStack.push()}, like a URL, or a java script
    object that includes a set of inital properties to be set on the page. This page will be the first
    added to the stack once the tab is loaded.
    TabsPage will by default not try to load the inital page for all tabs at once, but instead lazy
    load them as needed. If you want to load a tab in the background immediately, set
    \l{Tab::loadOnCompleted}{loadOnCompleted} to \c true.

    When loaded, tab property \l{Tab::loaded}{loaded} will be set to \c true and the first page in the page stack will
    be available (through Tab.pageStack.currentPage, or just Tab.currentPage). Once a tab is loaded, it
    will not unload again unless necessary.

    NB: Once TabsPage is initialized, each tab will be reparented into an internal component.
    To access a tab, use \l{getTab()}{Tab.getTab} (e.g: getTab(\l{Tab::tabIndex}{someTab.tabIndex}))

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
*/

Page {
    id: root

    /*! This property points to the current tab, and will only
        change after flicking/transitions has stopped. Can
        also be set programatically to change tab, but will
        be ignored if \l{TabsPage::moving}{moving} is \c true. */
    property int currentTabIndex: 0

    /*! This property is intended as a hint for highlighting
        tab icons, and will update while flicking, as
        opposed to currentTabIndex. Read-only. */
    property alias tabBarIndex: tabList.currentIndex

    /*! This property reports the number of tabs inside the TabsPage */
    property alias tabCount: tabModel.count

    /*! Once TabsPage is initialized, each tab will be reparented into an
        internal component. Therefore, to access a \l{Tab}{tab}, use this function
        (e.g: getTab(\l{Tab::tabIndex}{someTab.tabIndex})) */
    function getTab(index) { return tabModel.get(index).tabItem }

    /*! This property is true whenever the user swipes between tabs. */
    property bool moving: false

    /*! This property describes whether the user is allowed to
        flick between tabs. */
    property alias interactive: tabList.interactive

    /*! \internal Shadow the header property from Page. */
    property Item header
    /*! \internal */
    onHeaderChanged: {
        __setHeaderAnchor = false
        console.log("Setting header in TabsPage is not supported.")
    }

    // ********** PRIVATE API **********

    // This component uses ListView to implement the swiping between tabs.
    // And ListView will inform that the current index has changed once the
    // user swipe a list item (tab) more than half the screen. But we want
    // to change the active tab only when the tab stands still, and
    // besides, we want to inform about activating/deactivating states.
    // Therefore, we need to implement logic for keeping track of these
    // matters ourselves:

    /*! \internal _activatingTab is the tab the user is
        swiping towards (its status limit becomes PageStatus.Activating)*/
    property Item _activatingTab: noTab
    /*! \internal */
    property int _activatingTabIndex: 0
    /*! \internal */
    property int _activatingTabRequestedStatusLimit: PageStatus.Active
    /*! \internal */
    property Item _deactivatingTab: noTab
    /*! \internal */
    property real _prevContentX: 0

    /*! \internal Because of visibility issues, we need to ensure that we dont
        set Inactive status before the current tab is actually
        out of view. After struggeling with ListView, using
        _aboutToDeactivateWorkaround seems to be the only way */
    property Item _aboutToDeactivateWorkaround: noTab

    /*! \internal All tabs added to _tmpTabContainer will eventually be
        reparented to a delegate in the list view (tabList) */
    default property alias _tmpTabContainer: tabContainer.data

    Component.onCompleted: {
        // Read all Tabs into the tabsModel, and
        // assign it to the list view:
        var tabs = tabContainer.children
        for (var i=0; i<tabs.length; ++i) {
            var tab = tabs[i]
            if (tab.hasOwnProperty("tabIndex")) {
                tabModel.append({"tabItem" : tab})
                tab.tabIndex = i
                tab.tabsPage = root
                if (tab.loadOnCompleted)
                    tab.load()
            }
        }

        if (tabModel.count === 0)
            return

        tabList.currentIndex = currentTabIndex
        tabList.model = tabModel
        _activatingTabIndex = currentTabIndex
        _activatingTab = getTab(_activatingTabIndex)
        if (!toolBar)
            toolBar = defaultToolBar.createObject(root)
        _setActivatingTabStatusLimit(PageStatus.Active)
    }

    /*! \internal */
    onTabBarIndexChanged: {
        if (moving)
            return
        currentTabIndex = tabBarIndex
    }

    /*! \internal */
    onCurrentTabIndexChanged: {
        if (moving)
            return
        if (currentTabIndex < 0 || currentTabIndex >= tabModel.count)
            return

        _aboutToDeactivateWorkaround = _activatingTab
        _activatingTabIndex = currentTabIndex
        _activatingTab = getTab(_activatingTabIndex)
        _setActivatingTabStatusLimit(PageStatus.Active)
        tabList.currentIndex = currentTabIndex
    }

    /*! \internal If statusLimit or visibility changes, we also need
        to change the status of Tab.statusLimit */
    onStatusChanged: {
        _setActivatingTabStatusLimit(_activatingTabRequestedStatusLimit)
        if (_deactivatingTab.statusLimit === PageStatus.Deactivating)
            _deactivatingTab.statusLimit = Math.min(PageStatus.Deactivating, status)
    }
    /*! \internal */
    onVisibleChanged: _setActivatingTabStatusLimit(_activatingTabRequestedStatusLimit)

    /*! \internal */
    function _setActivatingTabStatusLimit(status) {
        // Keep statusLimit of tabs within TabsPage.status, so
        // that we don't tell a page inside a Tab that it's
        // Active, when TabsPage itself is not:
        _activatingTabRequestedStatusLimit = status
        if (visible)
            _activatingTab.statusLimit = Math.min(_activatingTabRequestedStatusLimit, status)
        else
            _activatingTab.statusLimit = PageStatus.Inactive
    }

    /*! \internal */
    function setActivatingTab(index)
    {
        // This function will update the status of the tab at position index to be
        // activating (unless it is already active). One of the _previous_ adjacent
        // tabs is outside view, and will therefore be set to inactive:
        var leftTab = (_activatingTabIndex > 0) ? getTab(_activatingTabIndex - 1) : noTab
        if (index === tabModel.count) {
            leftTab.statusLimit = PageStatus.Inactive
            return
        }

        var rightTab = (_activatingTabIndex < tabModel.count - 1) ? getTab(_activatingTabIndex + 1) : noTab
        if (index === -1) {
            rightTab.statusLimit = PageStatus.Inactive
            return
        }

        // INVARIANT: We have a new tab sliding in from the side:
        _activatingTab = getTab(index)
        _activatingTabIndex = index

        // Set _previous_ adjacent tabs to incative:
        if (leftTab !== _activatingTab)
            leftTab.statusLimit = PageStatus.Inactive
        if (rightTab !== _activatingTab)
            rightTab.statusLimit = PageStatus.Inactive

        if (_activatingTab.statusLimit === PageStatus.Inactive)
            _setActivatingTabStatusLimit(PageStatus.Activating)
    }

    /*! \internal workaround for QTBUG-21580 */
    data: [
    Connections {
        target: tabList

        /*! \internal */
        onMovementStarted: {
            // Since contentX will change before Flickable.moving, we
            // need to listen to movementStarted and set our own 'moving'
            // to distinguish between changes to currentIndex and swiping
            // (only the latter should set activating/deactivating states)
            if (tabModel.count === 0)
                return
            moving = true
            _setActivatingTabStatusLimit(PageStatus.Deactivating)
            _deactivatingTab = _activatingTab
        }

        /*! \internal */
        onContentXChanged: {
            if (!moving) {
                if (tabList.contentX === tabList.currentItem.x)
                    _aboutToDeactivateWorkaround.statusLimit = PageStatus.Inactive
                return
            }

            if (tabList.contentX > _prevContentX) {
                if (tabList.contentX > _activatingTab.parent.x)
                    setActivatingTab(_activatingTabIndex + 1)
            } else {
                if (tabList.contentX < _activatingTab.parent.x)
                    setActivatingTab(_activatingTabIndex - 1)
            }

            _prevContentX = tabList.contentX
        }

        /*! \internal */
        onMovementEnded: {
            if (tabModel.count === 0)
                return
            if (_activatingTabIndex > 0)
                getTab(_activatingTabIndex - 1).statusLimit = PageStatus.Inactive
            if (_activatingTabIndex < tabModel.count - 1)
                getTab(_activatingTabIndex + 1).statusLimit = PageStatus.Inactive
            _setActivatingTabStatusLimit(PageStatus.Active)
            currentTabIndex = _activatingTabIndex
            moving = false
        }
    },

    Item {
        // Sentinel value that helps
        // code elsewhere to be more clean
        id: noTab
        visible: false
        property int statusLimit
    },

    ListModel {
        id: tabModel
    },

    ListView {
        id: tabList
        anchors.fill: parent
        highlightMoveVelocity: -1
        orientation: ListView.Horizontal
        snapMode: ListView.SnapOneItem
        highlightRangeMode: ListView.StrictlyEnforceRange
        // We want to avoid loading delegates in and out all the
        // time, and we therefore set cacheBuffer to a large value:
        cacheBuffer: 3000

        delegate: Item {
            id: tabParent
            width: root.width
            height: root.height

            Component.onCompleted: {
                // The 'trick' used is to reparent each Tab child
                // of 'tabContainer' into the corresponding delegate:
                var tab = getTab(index)
                tab.parent = tabParent
            }
            Component.onDestruction: {
                var tab = getTab(index)
                tab.parent = hiddenTabs
            }
        }
        Item {
            id: hiddenTabs
            visible: false
        }
    },

    Item {
        id: tabContainer
        // If you add non-Tabs into the TabsPage, they
        // will be reparented inside this container.
    }
    ]

    Component {
        id: defaultToolBar
        ToolBar {
            TabBar {
                tabsPage: root
                Repeater {
                    model: tabModel
                    TabIcon {
                        iconId: modelData.iconId != "" ? modelData.iconId : modelData.iconSource
                    }
                }
            }
        }
    }
}

