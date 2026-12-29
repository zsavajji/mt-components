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
import "shadereffects"
import "private/ObjectDump.js" as ObjectDump

/*!
    \qmlclass QtQuickComponents.Mt::FilterMenu
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation

    A \l{Menu}s which changes to the Theme.accent color when activated,
    and keeps its \l{Menu::lastSelectedItem} on top.  It is named this way because
    the original conceived use for it is to filter the contents of a \l{http://doc.qt.nokia.com/latest/qml-listview.html}{ListView}; for
    example in an email application, when the user chooses a different
    mail folder (or filter) he will filter a different subset of emails.

    Items are added to the \l{Header} in left-to-right order, and for
    the FilterMenu it's especially important that it is added first because
    it is opaque and can cover other menus, ToolIcons etc. which may be
    added to the right.

    This type of Menu expands the same way as the \l{OptionMenu}
    (with a bouncing animation), but the height is initially
    FilterMenuStyle.collapsedHeight in order to accommodate the
    display of the \l{Menu::lastSelectedItem} on top.
*/
Menu {
    id: filterMenu

    // ----------------------------------------------------
    // public API

    /*!
        \qmlmethod bool FilterMenu::select(int)

        Select the item at the given index, if it is a MenuItem.
    */
    function select(index) {
        if (children[index].hasOwnProperty("__menuItemType")) {
            __previousSelectedItem = lastSelectedItem;
            lastSelectedItem = children[index];
            lastSelectedItem.triggered()
            return true;
        }
        return false;
    }

    /*!
        \qmlmethod bool FilterMenu::selectByProperty(int, string)

        Select the item which has the given property value, if it exists.
        Returns true if found, false if not
    */
    function selectByProperty(prop, value) {
        for (var i = 0; i < children.length; ++i) {
            var ch = children[i];
            if (ch[prop] === value) {
                __previousSelectedItem = lastSelectedItem;
                lastSelectedItem = ch;
                lastSelectedItem.triggered()
                return true;
            }
        }
        return false;
    }

    // ----------------------------------------------------
    // reinitialization of existing properties
    anchors.right: parent.right
    __flickable.contentY: lastSelectedItem == undefined ? 0 : Math.max(0,
        Math.min(lastSelectedItem.y, __menuItems.height - style.maxHeight))

    /*! \internal */
    itemStyle: FilterMenuItemStyle {}

    /*! \internal */
    style: FilterMenuStyle {}

    height: style.collapsedHeight

    /*!
        \c true when the Filter menu is clicked, and expanded
    */
    activated: false

    leftOffset: __siblingIsToLeft ? Math.min(
        parent.width * filterMenu.style.widthFractionLimit, __sibling.__rightMaxX) : 0

    // ----------------------------------------------------
    // private properties

    /*! \internal */
    property string __filterMenuType
    /*! \internal \readonly
        The right-side X coordinate of the widest item in the menu,
        including the indicator icon and the spacing around it
    */
    __rightMaxX: maxTextWidth + indicator.width +
        style.textToIconSpacing + style.leftMargin
    on__RightMaxXChanged: currentSelectionText.updateWidth()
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

    /*!
       \internal

       If there are multiple FilterMenus on one Header, then
       Component.onCompleted will set this pointer to the "other" sibling.
       The QtObject type is really a pointer, so it's initially
       null rather than undefined.
    */
    property QtObject __sibling: null

    /*! \internal
        If true, it means __sibling exists AND is to my left on the Header.
    */
    property bool __siblingIsToLeft: false

    property alias __currentSelection: currentSelection

    /*!
      Emitted when the current selected item is changed. Most commonly this
      happens when the user clicks the active menu.
    */
    onLastSelectedItemChanged: {
        if (__previousSelectedItem != undefined && __previousSelectedItem.__selected != undefined)
            __previousSelectedItem.__selected = false;
        if (lastSelectedItem != undefined && lastSelectedItem.__selected != undefined)
            lastSelectedItem.__selected = true;
    }

    /*
        A "top cover" which always sits on top of the Z-order at y=0, but
        is visible only during the animation.
        Its purpose is to show the current selection while the
        rest of the __flickable slides underneath.
    */
    data: [
        Rectangle {
            id: currentSelection
            objectName: "currentSelection"
            color: "transparent"
            x: leftOffset

            width: x == 0 && __sibling != null ? __sibling.leftOffset :
                (currentSelection.parent.hasOwnProperty("__titleTextWidth") &&
                    currentSelection.parent.__titleTextWidth > 0 ?
                    currentSelection.parent.__titleTextWidth : filterMenu.width - leftOffset)
            height: filterMenu.style.itemHeight
            visible: !activated || lastSelectedItem.y <= __flickable.contentY

            Text {
                id: currentSelectionText
                elide: Text.ElideRight
                font.family : itemStyle.fontFamily
                font.pixelSize : itemStyle.fontPixelSize
                font.weight: (activated ? itemStyle.selectedFontWeight : itemStyle.fontWeight)
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.leftMargin: filterMenu.style.leftMargin
                color: filterMenu.style.itemTextColor
                height: parent.height
                verticalAlignment: Text.AlignVCenter
                text: lastSelectedItem ? lastSelectedItem.text : ""

                property real widthLimit: parent.width - filterMenu.style.leftMargin -
                        indicator.width - filterMenu.style.textToIconSpacing -
                        (__siblingIsToLeft ? filterMenu.style.rightMargin : 0)
                onTextChanged: updateWidth()

                function updateWidth() {
                    if (widthLimit > 0)
                        width = Math.min(implicitWidth + filterMenu.style.textToIconSpacing, widthLimit)
                    else
                        width = implicitWidth + filterMenu.style.textToIconSpacing
                    indicator.x = x + width
                }
            }

            ColorizedImage {
                id: indicator
                visible: !activated && filterMenu.children.length > 1
                anchors.verticalCenter: currentSelectionText.verticalCenter
                source: filterMenu.style.indicatorIcon
            }

            MouseArea {
                anchors.fill: currentSelectionText
                onClicked:  toggleActivated()
                enabled: filterMenu.children.length > 1
            }
        }
    ]

    SharedProperties {
        id: __applicationProperties
        group: "QtQuickComponents.Mt.Application"
    }

    function reparentIfNecessary() {
        if (__reparented)
            return;
        // Reparent the menu to the VerticalExpander's ActivationGroup,
        // but keep the currentSelection parented to the Header.
        var header = filterMenu.parent
        currentSelection.parent = header

        // __applicationProperties.get("window").verticalExpander.swallow(filterMenu)
        // XXX workaround for single-process model: the ApplicationWindow might be
        // from another app, because there is only one SharedProperties instance
        var appWindow = parent;
        while (appWindow && !appWindow.hasOwnProperty('__applicationWindowType'))
            appWindow = appWindow.parent;
        if (appWindow)
        {
            appWindow.verticalExpander.swallow(filterMenu)
            __verticalExpander = appWindow.verticalExpander
        }
        else {
            console.log("FilterMenu failed to reparent itself to the ApplicationWindow!")
            return;
        }
        __reparented = true;
    }

    Component.onCompleted: {
        assignDefaultSelection()

        // Find my sibling: any other FilterMenu within the same
        // Header which is currently my parent
        var foundMyself = false;
        for (var i = parent.children.length - 1; i >= 0 && !__sibling; --i) {
            var sibling = parent.children[i];
            if (sibling == filterMenu) {
                foundMyself = true;
            }
            else if (sibling.hasOwnProperty("__filterMenuType")) {
                __sibling = sibling;
                sibling.__sibling = filterMenu;
                if (foundMyself)
                    __siblingIsToLeft = true;
            }
        }

        // If I've got something to show, the Header does not need
        // to show the title, because it would be covered up anyway.
        if (parent != undefined && __menuItems.children.length > 0)
            parent.titleTextVisible = false;
        reparentIfNecessary();
        // If the app developer sets the left offset to indent the
        // menu, or if it's automatically indented because it's the
        // second FilterMenu in the same header, we don't need
        // the usual margin on the items.  This makes it possible
        // to align the second menu exactly on the centerline of
        // the screen, for example.
        if (leftOffset != 0)
            style.leftMargin = 0
        currentSelectionText.updateWidth()
        // because this menu has the accent color background,
        // scrollbars should be white.  This should be done declaratively
        // but for some reason it doesn't work, so we just assign it instead.
        __scrollDecorator.style.theme = Theme.Dark
    }

    /*!
        Emitted when the Filter menu is activated by clicking, showing the
        Menu contents
    */
    onActivatedChanged: {
        reparentIfNecessary();
        state = (activated ? "activated" : "");
        __verticalExpander.cutStart = currentSelection.height;
        __verticalExpander.cutEnd = Qt.binding(function() { return filterMenu.height })
    }

    states: [
        State {
            name: ""
            PropertyChanges {
                target: currentSelection
                color: "transparent"
            }
            PropertyChanges {
                target: currentSelectionText
                color: filterMenu.style.itemTextColor
            }
        },
        State {
            name: "activated"
            PropertyChanges {
                target: filterMenu
                height: __flickable.height
            }
            PropertyChanges {
                target: currentSelection
                color: Theme.accentColor
            }
            PropertyChanges {
                target: filterMenu
                color: filterMenu.style.activatedBackground
                explicit: true
            }
            PropertyChanges {
                target: currentSelectionText
                color: filterMenu.itemStyle.textColor
                explicit: true
            }
        },
        State {
            name: "otherActivated"
            PropertyChanges {
                target: currentSelection
                color: Theme.accentColor
            }
            PropertyChanges {
                target: currentSelectionText
                color: filterMenu.style.adjacentActivatedForeground
            }
            PropertyChanges {
                target: filterMenu
                visible: false
            }
        }
    ]

    transitions: [
        Transition {
            to: "activated"
            SequentialAnimation {
                // Reparent the currentSelections to stack on top of the VE
                // so that we can see the other menu items sliding underneath
                ScriptAction {
                    script: {
                        currentSelection.parent = __verticalExpander.parent
                        if (__sibling) {
                            __sibling.__currentSelection.parent = __verticalExpander.parent
                            __sibling.state = "otherActivated"
                        }
                    }
                }
                // Properties which need to be temporarily
                // held back from going to their activated-state values
                PropertyAction {
                    target: currentSelection
                    property: "color"
                    value: Theme.accentColor
                }
                // The actual transition animation
                NumberAnimation {
                    id: activationAnimation
                    property: "height"
                    duration: filterMenu.style.fadeOutDuration
                    easing.type: Easing.OutBounce
                }
            }
        },
        Transition {
            to: ""
            SequentialAnimation {
                // Avoid any delay in the other sibling's state change: do it now!
                // This plus the "activated" ScriptAction replaces the
                // on__OtherFilterMenuActivatedChanged which
                // was triggering the state change for the sibling before,
                // and thereby fixes the color flashing that was caused by
                // sequential rather than parallel state changes.
                ScriptAction { script:  if (__sibling) __sibling.state = "" }
                // Properties which need to be temporarily
                // held back from reverting to their default-state values
                PropertyAction {
                    target: currentSelection
                    property: "color"
                    value: Theme.accentColor
                }
                // The actual transition animation
                NumberAnimation {
                    id: deactivationAnimation
                    property: "height"
                    duration: filterMenu.style.fadeOutDuration
                    easing.type: Easing.OutBounce
                }
                PropertyAction {
                    target: filterMenu
                    property: "activated"
                    value: false
                }
                // Reparent the currentSelections back to the Header
                // now that the other menu items are done sliding underneath
                ScriptAction {
                    script: {
                        currentSelection.parent = header
                        if (__sibling)
                            __sibling.__currentSelection.parent = header
                        currentSelection.color = "transparent";
                        currentSelectionText.updateWidth();
                    }
                }
            }
        }
    ]
}
