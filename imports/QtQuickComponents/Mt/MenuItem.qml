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
    \qmlclass MenuItem
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \since QtQuickComponents.Mt 1.0

    \brief An individual selection in a Menu,
    representing an action to be performed when selected.

    MenuItem represents an item in a selection menu, i.e., a \l Menu
    from which a single item can be selected. When an item is
    selected, e.g. by clicking on it, an action is performed.

    MenuItem has two public members: the \l text string property and the
    \l triggered signal. The text is displayed on the item. The
    \l triggered signal is emited when the item is selected from the
    menu. You can connect to this signal for implementing the action
    associated with the item.

    MenuItems are typically added directly to an OptionMenu or a FilterMenu,
    however for a ContextMenu the MenuLayout is still necessary for now.
    Here is a code example that shows use of MenuItem:

    \qml
        OptionMenu {
            id: myMenu
            MenuItem {text: "Red"; onTriggered: { colorRect.color = "darkred" } }
            MenuItem {text: "Green"; onTriggered: { colorRect.color = "darkgreen" }}
            MenuItem {text: "Blue"; onTriggered: { colorRect.color = "darkblue" }}
        }
    \endqml

    \sa FilterMenu, ContextMenu
*/

Item {
    id: root

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::MenuItem::text

        The text displayed on the menu item. The text should
        describe the action that selecting the item will perform.
    */
    property string text

    /*!
        The triggered() signal is emitted when the item is selected from the
        menu. You can connect to this signal to perform the action
        associated with the item.

        \qml
            MenuItem {
                text: "Edit Contact"
                onTriggered: pageStack.push(Qt.resolvedUrl("ContactEditPage.qml"))
            }
        \endqml
    */
    signal triggered

    /*!
        The clicked() signal is emitted when the user clicks this item on a
        Menu, but not when a MenuItem is programmatically selected.
        It is needed for internal use, and it is OK for applications to
        connect to it as well.  But the MenuItem in Qt Desktop Components
        supplies the triggered() signal for the use of applications, so if you
        want your application to be slightly more portable you can use the
        \l triggered signal instead.  If you want to handle only a click and
        not a selection by other means, you can connect to this signal.
    */
    signal clicked(variant sender)

    // ----------------------------------------------------
    // style (recommended to leave set to defaults)

    /*!
        Platform-specific property to define the style of the MenuItem.
        Note this property is not cross-platform.
    */
    property MenuItemStyle style: MenuItemStyle {}

    /*!
        \internal
        \deprecated use the style property instead
    */
    property alias platformStyle: root.style

    // ----------------------------------------------------
    // reinitialization of existing properties

    width: parent ? parent.width: 0
    height: root.style.height

    // this is used by Menu to query the widest element for the dual-filter case
    implicitWidth: menuText.implicitWidth

    // ----------------------------------------------------
    // implementation

    /*! \internal */
    property string __menuItemType

    /*! \internal */
    property bool __selected: false

    Rectangle {
       id: backgroundRec
       // ToDo: remove hardcoded values
       color: mouseArea.pressed && mouseArea.containsMouse ? "darkgray" : "transparent"
       anchors.fill : root
       opacity : 0.5
    }

    Text {
        id: menuText
        text: parent.text
        elide: Text.ElideRight
        font.family : root.style.fontFamily
        font.pixelSize : root.style.fontPixelSize
        font.weight: root.__selected ? root.style.selectedFontWeight : root.style.fontWeight
        color: root.style.textColor
        anchors.fill: root
        anchors.topMargin: root.style.topMargin
        anchors.leftMargin : root.style.leftMargin
        anchors.rightMargin : root.style.rightMargin
        horizontalAlignment: root.style.horizontalAlignment
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent

        /*! \internal */
        onClicked: {
            if (parent.enabled) {
                parent.clicked(parent);
                parent.triggered();
            }
        }

        /*! \internal */
        onPressAndHold: { }

        DebugRect{objectName: "menuitem_MouseArea"}
    }

    /*! \internal */
    onClicked: if (parent && parent.closeLayout != undefined) parent.closeLayout();
}
