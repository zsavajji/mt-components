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

/*!
    \qmlclass TabBar
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \since 1.0

    \brief Provides a component for positioning tab icons in a tab bar.

    TabBar is a component used as a container for tab icons.

    \section1 The Default Tab Bar

    TabsPage provides a tab bar by default. The default tab bar uses
    icons defined for each Tab element.

    \qml
    TabsPage {
        Tab {
            initialPage: homeTab
            iconId: "home"
        }
        Tab {
            initialPage: contactsTab
            iconId: "contacts"
        }
        Tab {
            initialPage: dialerTab
            iconId: "dialer"
        }
    }
    \endqml

    The screenshot below shows the result of the code snippet.

    \image TODO_screenshot_tabbar.png

    There is rarely need to use TabBar directly unless it is desired
    to have other components in addition tab icons in the tool bar.

    \section1 Using a Tab Bar

    The code snippet below defines a tool bar that contains a back
    button and a tab bar with three icons. Notice that the tab bar
    needs to be associated to the corresponding tabs page to enable
    tab navigation.

    \qml
    TabsPage {
        id: tabsPage

        Tab { initialPage: Qt.resolvedUrl("HomeTab.qml").toString() }
        Tab { initialPage: Qt.resolvedUrl("ContactsTab.qml").toString() }
        Tab { initialPage: Qt.resolvedUrl("DialerTab.qml").toString() }

        toolBar: ToolBar {
            BackIcon { }
            TabBar {
                tabsPage: tabsPage
                TabIcon { iconId: "home" }
                TabIcon { iconId: "contacts" }
                TabIcon { iconId: "dialer" }
            }
        }
    }
    \endqml

    If there was no need for the back button, the whole ToolBarLayout code
    above could be left out and the default tabs would be provided out of
    the box.

    \sa TabIcon, TabsPage
*/

Item {
    id: root

    /*!
        This property holds the TabsPage component that the tab bar is attached to.
    */
    property Page tabsPage

    /*!
        This property holds the index of the tab bar's current tab.

        The default value is \c -1.
    */
    property int currentIndex: -1 // read & write

    /*! \internal */
    default property alias data: layout.data
    /*! \internal */
    property bool __expanding: true // Layout hint used but ToolBarLayout
    /*! \internal */
    property alias __parentLayout: layout.__parentLayout
    /*! \internal */
    property TabBarStyle style: TabBarStyle {}

    implicitWidth: style.preferredWidth
    height: parent ? parent.height : 0

    Rectangle {
        id: separator
        width: style.separatorWidth
        height: style.separatorHeight
        color: style.separatorColor
        anchors.verticalCenter: parent.verticalCenter
        visible: root.__parentLayout && root.__parentLayout.__hasBackIcon
    }

    Rectangle {
        id: indicator

        width: style.indicatorWidth
        height: style.indicatorHeight
        anchors.bottom: parent.bottom

        color: style.indicatorColor
        visible: eg.checkedParent && eg.checkedItem.visible

        x: visible ? eg.checkedParent.x + eg.checkedItem.x
                     + (eg.checkedItem.width - indicator.width) / 2 : 0

        Behavior on x {
            enabled: indicator.visible
            NumberAnimation { duration: style.indicatorMoveDuration }
        }
    }

    ExclusiveGroup {
        id: eg

        property Item checkedParent: checkedItem ? checkedItem.parent : null

        onCheckedItemChanged: {
            if (root.tabsPage) {
                root.currentIndex = layout.visibleItems.indexOf(checkedItem);
                if (root.tabsPage.moving === false)
                    root.tabsPage.currentTabIndex = root.currentIndex;
            }
        }
    }

    ToolBarLayout {
        id: layout
        anchors.fill: parent

        property variant visibleItems: layout.__visibilityGroup.visibleItems

        function checkItem(index) {
            if (index >= 0 && visibleItems && index < visibleItems.length) {
                var item = visibleItems[index];
                if (item.checkable !== undefined)
                    item.checked = true;
            }
        }

        Connections {
            target: layout.__visibilityGroup
            onItemAdded: {
                if (item.checkable !== undefined) {
                    item.checkable = true;
                    eg.addCheckable(item);
                }
            }
            onItemRemoved: {
                if (item.checkable !== undefined)
                    eg.removeCheckable(item);
            }
            onVisibleItemsChanged: {
                if (tabsPage)
                    layout.checkItem(tabsPage.tabBarIndex)
                // N9 port: an initial currentIndex arrives before the icons do
                else if (!eg.checkedItem)
                    layout.checkItem(root.currentIndex)
            }
        }
    }

    /*! \internal */
    onCurrentIndexChanged: layout.checkItem(currentIndex)

    Connections {
        target: tabsPage
        onTabBarIndexChanged: layout.checkItem(tabsPage.tabBarIndex)
    }
}
