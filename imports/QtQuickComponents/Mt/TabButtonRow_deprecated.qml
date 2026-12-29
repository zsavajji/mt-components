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
import QtQuickComponents.Mt.Theme 1.0
import "Style"
import "private/ButtonGroup.js" as Private
import "private/Screen.js" as Screen
import "private"

Item {
    id: root

    property Page tabsPage

    property alias exclusive: row.exclusive
    property alias checkedButton: row.checkedButton

    onCheckedButtonChanged: {
        var currentIndex = Private.buttons.indexOf(row.checkedButton);
        if (currentIndex != -1) {
            if (tabsPage)
                tabsPage.currentTabIndex = currentIndex;
        }
    }

    default property alias children: row.children
    property TabButtonStyle style: TabButtonStyle {}
    property alias platformStyle: root.style // deprecated (use "style" property)

    property bool __expanding: true // Layout hint used but ToolBarLayout

    width: style.buttonWidthLarge
    height: parent.height

    Rectangle {
        id: indicator
        width: 48
        height: 3
        color: Theme.accentColor
        anchors.bottom: parent.bottom
        Behavior on x {
            enabled: indicator.visible
            NumberAnimation {
                duration: 100
            }
        }
        x: visible ? (checkedButton.x + (checkedButton.width - indicator.width) / 2) : x
        visible: checkedButton && checkedButton.visible
   }

    Row {
        id: row

        property bool exclusive: true
        property Item checkedButton

        anchors.left: parent.left
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: 2
    }

    Connections {
        target: tabsPage
        onTabBarIndexChanged: {
            var button = Private.buttons[tabsPage.tabBarIndex];
            if (button)
                button.checked = true;
        }
    }

    Component.onCompleted: {
        Private.create(row, {
            exclusive: exclusive,
            prepareItem: function(item) {
               if (row.exclusive && item["checkable"] !== undefined)
                   item.checkable = true;
            },
            setPosition: function(button, position, index) {
                if (tabsPage && index == tabsPage.tabBarIndex)
                    button.checked = true
            },
            resizeChildren: function() {
               var extraPixels = row.width % Private.visibleButtons;
               var spacingPixels = (Private.visibleButtons - 1) * row.spacing / Private.visibleButtons;
               var buttonSize = (row.width - extraPixels) / Private.visibleButtons - spacingPixels;
               Private.buttons.forEach(function(item, i) {
                   if (!item || !item.visible)
                       return;
                   if (extraPixels > 0) {
                       item.width = buttonSize + 1;
                       extraPixels--;
                   } else {
                       item.width = buttonSize;
                   }
               });
           }
        });
        // TODO: check this with landscape design
        //screen.currentOrientationChanged.connect(Private.updateButtons);
    }

    Component.onDestruction: {
        // TODO: check this with landscape design
        //screen.currentOrientationChanged.disconnect(Private.updateButtons);
        Private.destroy();
    }

    DeprecationWarning {
        target: root
        message: "WARNING: TabButtonRow is deprecated.\nUse TabBar instead."
    }
}
