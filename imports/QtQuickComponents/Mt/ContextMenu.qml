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
import "shadereffects"
import QtQuickComponents.Mt.Theme 1.0

/*!
    \qmlclass QtQuickComponents.Mt::ContextMenu
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup core-and-chrome
    A \l{Menu}s which has "rule" images on the top and bottom,
    and appears to slide out above or below a ListView or GridView delegate.
    It holds "actions" (\l{MenuItem}s with onTriggered handlers)
    and doesn't do anything special with lastSelectedItem.
*/
Menu {
    id: contextMenu

    // ----------------------------------------------------
    // public API

    /*!
        Open the menu near the given item; decide dynamically whether to open
        above or below the item, so that there will be space to show the menu.
        In case the given item is a grid view delegate, the menu will also be
        aligned horizontally along either the right side or left side of the item,
        depending which way allows the menu to fit better.
        @param item typically a list view or grid view delegate
    */
    function openAt(item) {
        sourceItem = item;
        reparentIfNecessary();
        var itemTopCoords = __verticalExpander.mapFromItem(item, 0, 0);
        var topOfItem = itemTopCoords.y;
        var bottomOfItem = topOfItem + item.height;
        if (bottomOfItem <= __verticalExpander.height / 2) {
            __verticalExpander.cutStart = bottomOfItem;
            __verticalExpander.cutEnd = Qt.binding(function() { return bottomOfItem + contextMenu.height })
        } else {
            __verticalExpander.cutStart = topOfItem;
            __verticalExpander.cutEnd = Qt.binding(function() { return topOfItem - contextMenu.height })
        }
        if (itemTopCoords.x < width / 2) {
            leftOffset = item.x
            contextMenu.itemStyle.horizontalAlignment = Text.AlignLeft
            contextMenu.itemStyle.rightMargin = 0
            activated = true;
        } else {
            leftOffset = 0;
            contextMenu.itemStyle.rightMargin = __menuItems.width + __menuItems.x - (itemTopCoords.x + item.width)
            contextMenu.itemStyle.horizontalAlignment = Text.AlignRight
            activated = true;
        }
    }

    /*!
        Open the menu vertically above the given item.
        Note: probably you want the openAt function instead,
        which will decide whether the menu fits better above or below
        the given item.
        @param item typically a list view or grid view delegate
    */
    function openAbove(item) {
        sourceItem = item;
        reparentIfNecessary();
        var bottomCoords = __verticalExpander.mapFromItem(item, 0, 0);
        __verticalExpander.cutStart = bottomCoords.y;
        __verticalExpander.cutEnd = Qt.binding(function() { return bottomCoords.y - contextMenu.height })
        activated = true;
    }

    /*!
        Open the menu vertically above the given item.
        Note: probably you want the openAt function instead,
        which will decide whether the menu fits better above or below
        the given item.
        @param item typically a list view or grid view delegate
    */
    function openBelow(item) {
        sourceItem = item;
        reparentIfNecessary();
        var topCoords = __verticalExpander.mapFromItem(item, 0, item.height);
        __verticalExpander.cutStart = topCoords.y;
        __verticalExpander.cutEnd = Qt.binding(function() { return topCoords.y + contextMenu.height })
        activated = true;
    }

    /*! \readonly
        The item which is the context for this menu.
        (The last item which was passed into openAt, openAbove or openBelow.)
    */
    property Item sourceItem

    // ----------------------------------------------------
    // reinitialization of existing properties

    style: ContextMenuStyle {}
    itemStyle: ContextMenuItemStyle {}
    height: 0
    width: parent.width
    activated: false

    // ----------------------------------------------------
    // implementation

    /*! \internal */
    property string __optionMenuType

    /*! \internal
        Has this menu been successfully reparented to
        the VerticalExpander's ActivationGroup yet?
    */
    property bool __reparented: false

    /*! \internal
        A convenience reference which is set in reparentIfNecessary
        to avoid the need to find it again later.
    */
    property VerticalExpander __verticalExpander

    SharedProperties {
        id: __applicationProperties
        group: "QtQuickComponents.Mt.Application"
    }

    /*! \internal
        Reparent the menu into the ActivationGroup within the
        ApplicationWindow's VerticalExpander's "mouth".
        This is necessary so that the rest of the visible content can be
        pushed downwards or upwards when the menu opens.
    */
    function reparentIfNecessary() {
        if (__reparented)
            return;
        // __applicationProperties.get("window").verticalExpander.swallow(contextMenu)
        // XXX workaround for single-process model: the ApplicationWindow might be
        // from another app, because there is only one SharedProperties instance
        var appWindow = parent;
        while (appWindow && !appWindow.hasOwnProperty('__applicationWindowType'))
            appWindow = appWindow.parent;
        if (appWindow) {
            contextMenu.__verticalExpander = appWindow.verticalExpander
            contextMenu.__verticalExpander.swallow(contextMenu)
            __reparented = true;
        } else {
            console.log("ContextMenu failed to reparent itself to the ApplicationWindow!")
        }
        // Because this menu has a dark background,
        // scrollbars should be white.  This should be done declaratively
        // but for some reason it doesn't work, so we just assign it instead.
        __scrollDecorator.style.theme = Theme.Dark
    }

    /*!
      Emitted when \l activated changes. This will also ensure the internal
      state is correctly set and ensure the activator is checked.

      \internal
    */
    onActivatedChanged: {
        state = (activated ? "activated" : "")
    }

    states: [
        State {
            name: "activated"
            PropertyChanges {
                target: contextMenu
                height: __flickable.height
            }
        }
    ]

    transitions: [
        Transition {
            to: "activated"
            NumberAnimation {
                property: "height"
                duration: style.fadeOutDuration
                easing.type: Easing.OutBounce
            }
        },
        Transition {
            to: ""
            SequentialAnimation {
                NumberAnimation {
                    property: "height"
                    duration: style.fadeOutDuration
                    easing.type: Easing.OutBounce
                }
                PropertyAction {
                    target: contextMenu
                    property: "activated"
                    value: false
                }
            }
        }
    ]
}
