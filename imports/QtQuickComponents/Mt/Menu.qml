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
import "Style"

/*!
    A vertical column of \l{MenuItem}s, inside a
    \l{http://doc.qt.nokia.com/latest/qml-flickable.html}{Flickable}.
    This base implementation does not have any states or transitions;
    specialization is necessary to get opening/closing behaviors, because
    different types of Menus behave quite differently.
    \qmlclass QtQuickComponents.Mt::Menu
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
*/
Rectangle {

    // ----------------------------------------------------
    // Public API
    id: menu

    /*!
        A read-only accessor for the number of \l{MenuItem}s in the column.
    */
    property int itemCount: menuItems.children.length

    /*!
        When this is true, the Flickable is interactive.  Specializations may
        also use this flag to drive states and transitions to "open" the menu.
    */
    property bool activated: false

    /*!
        Toggle the \l{activated} property to the opposite state.
    */
    function toggleActivated() {
        if (menu.activated)
        {
            if (menu.state == "activated")
                // In this case, the state transition will set the bool
                // back to "false" when done with the closing animation.
                menu.state = "";
            else
                // Else there is no activated state, so set the bool directly.
                menu.activated = false;
        }
        else
            menu.activated = true;
    }

    /*!
        The height that a specialized Menu should become when \l{activated} is true.
        This is just a storage property, it doesn't cause any "opening" behavior by itself.
        Only the ThumbnailMenu actually uses it, so maybe it should be deprecated.
        This is because a Menu does not "reveal" by becoming taller, rather it
        slides into view and its height remains constant the whole time.
    */
    property int activatedHeight: flickable.height

    /*!
        The item which the user has last chosen.  In stateful specializations,
        it is actually the "current selected item"; in non-stateful Menus, there is no
        current selection so it is simply the item which the user has chosen last time.
    */
    property variant lastSelectedItem


    /*!
        Property into which \l{MenuItem}s are inserted.
    */
    property alias children: menuItems.children

    /*!
        Extra pixels by which the \l{MenuItem}s are to be offset from the left side.
        This is in addition to the internal margin.
        The main purpose is for the dual \l{FilterMenu} case, so that the right
        FilterMenu can be the same width as the \l{Header} but its items will
        be shifted over by the width of the items in the left FilterMenu.
    */
    property int leftOffset: 0

    /*!
        Maximum width of all the \l{MenuItem}s.
    */
    property real maxTextWidth: 0

    /*!
        Append a new MenuItem with the given properties.
        @param props of the form {"text": "Delete", ... }
    */
    function append(props) {
        itemComponent.createObject(menuItems, props);
    }

    /*!
        Append an instance of the given component, initialized with
        the given properties.
        @param component to instantiate
        @param props of the form {"text": "Copy", ... }
    */
    function appendComponent(component, props) {
        component.createObject(menuItems, props);
    }

    /*!
        Find the menu item (or custom component) with
        the given property/value combination and remove it.
        @param prop name of the property, as a string
        @param value value of the property
    */
    function remove(prop, value) {
        for (var i = 0; i < children.length; ++i) {
            var oldChild = children[i]
            if (oldChild[prop] === value) {
                if (lastSelectedItem === oldChild)
                    assignDefaultSelection();
                // disconnecting signals from Menu
                if (oldChild.clicked != undefined)
                    oldChild.clicked.disconnect(itemClicked);
                oldChild.implicitWidthChanged.disconnect(oldChild, itemWidthChanged);
                oldChild.parent = null;
                return true;
            }
        }
        return false;
    }

    // ----------------------------------------------------
    // reinitialization of existing properties
    width: parent.width
    height: flickable.height
    clip: true
    color: style.deactivatedBackground

    // ----------------------------------------------------
    // Design elements it's recommended to leave set to defaults

    /*! \internal */
    property MenuStyle style: MenuStyle {}
    /*! \internal */
    property MenuItemStyle itemStyle: MenuItemStyle {}

    // ----------------------------------------------------
    // sub-components

    /*! \internal */
    property Component itemComponent: Component {
        MenuItem { }
    }

    // ----------------------------------------------------
    // Private properties & aliases available for specialization

    /*! \internal */
    property real __rightMaxX: maxTextWidth + style.leftMargin

    /*! \internal */
    property alias __flickable: flickable

    /*! \internal */
    property alias __menuItems: menuItems

    /*! \internal */
    property alias __scrollDecorator: scrollDecorator

    /*! \internal */
    property alias __bottomRule: bottomRule

    /*! \internal
        The item which was selected before lastSelectedItem.
    */
    property variant __previousSelectedItem

    /*! \internal
        Default property into which \l{MenuItem}s are inserted.
    */
    default property alias menuData: menuItems.data

    /*! \internal
        When a MenuItem is clicked, set state = "", and the state transition
        (if there is one) will cause activated to be set to false after the
        animation is done.  If there is a state transition, the main purpose
        is to animate opening/closing of the menu.  If there is no transition
        (which there isn't, in this base implementation) then the value of
        \l{activated} is not important, so don't set it here.

        Also, remember the fact that the user clicked the item, and
        which one was clicked before that.
    */
    function itemClicked(sender) {
        state = "";
        if (lastSelectedItem != sender)
        {
            __previousSelectedItem = lastSelectedItem;
            lastSelectedItem = sender;
        }
    }

    /*! \internal
        Choose the first available MenuItem to set lastSelectedItem.
        To be called in onCompleted, except since only the FilterMenu really
        cares about having a selection, we don't need to do it in Menu.
        If it turns out that menuItems are to be found elsewhere than
        in my immediate children, a double loop might be necessary here.
    */
    function assignDefaultSelection() {
        for (var i = 0; i < menuItems.children.length; ++i)
        {
            // Could check for __menuItemType, but if nobody abuses the Menu
            // too much, this might be enough.  It's also important to the
            // FilterMenu to have some text to display, so an empty MenuItem
            // wouldn't be of much use.
            if (menuItems.children[i].text != undefined)
            {
                lastSelectedItem = menuItems.children[i];
                if (!__previousSelectedItem)
                    __previousSelectedItem = lastSelectedItem;
                return;
            }
        }
    }

    /*! \internal */
    function itemWidthChanged() {
        if (this.implicitWidth > 0 && this.implicitWidth > maxTextWidth)
            maxTextWidth = this.implicitWidth;
    }

    Flickable {
        id: flickable
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: Math.min(menuItems.height, style.maxHeight)
        interactive: activated && menuItems.height > height
        contentWidth: menuItems.width
        contentHeight: menuItems.height
        flickableDirection: Flickable.VerticalFlick

        Column {
            id: menuItems
            width: menu.width - style.leftMargin - style.rightMargin - leftOffset
            x: style.leftMargin + leftOffset
            property int prevChildrenLength

            onChildrenChanged: {
                if (children.length > prevChildrenLength) {
                    var newChild = children[children.length - 1]
                    if (newChild.style != undefined)
                        newChild.style = itemStyle
                    if (newChild.clicked != undefined)
                        newChild.clicked.connect(itemClicked);
                    newChild.implicitWidthChanged.connect(newChild, itemWidthChanged);
                }
                prevChildrenLength = children.length
            }
        }
    }

    ScrollDecorator {
        id: scrollDecorator
        flickableItem: flickable
    }

    ColorizedImage {
        id: topRule
        source: style.topRule
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: style.ruleLeftMargin
        anchors.rightMargin: style.ruleRightMargin
    }

    ColorizedImage {
        id: bottomRule
        source: style.bottomRule
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: style.ruleLeftMargin
        anchors.rightMargin: style.ruleRightMargin
    }
}
