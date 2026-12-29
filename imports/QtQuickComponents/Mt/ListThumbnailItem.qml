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

import "Style"
import "private"

/*!
    \qmlclass ListThumbnailItem
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup list-items
    \since QtQuickComponents.Mt 1.0

    \brief A general purpose thumbnail + text element to use within or outside a ListView.

    \qml
    Page {
        ListModel {
            id: books

            ListElement {
                title: "The Hitchhiker's Guide to the Galaxy"
                author: "Douglas Adams"
                cover: "thgg-mh.jpg"
            }
            ListElement {
                title: "On the Road"
                author: "Jack Kerouac"
                cover: "or-jk.jpg"
            }
            ListElement {
                title: "Moby-Dick"
                author: "Herman Melville"
                cover: "md-mh.jpg"
            }
            ListElement {
                title: "The Adventures of Tom Sawyer"
                author: "Mark Twain"
                cover: "tats-mt.jpg"
            }
            ListElement {
                title: "Niebla"
                author: "Miguél de Unamuno"
                cover: "n-mu.jpg"
            }
            ListElement {
                title: "Slaughterhouse-Five"
                author: "Kurt Vonnegut"
                cover: "sf-kv.jpg"
            }
            ListElement {
                title: "Orlando"
                author: "Virginia Woolf"
                cover: "o-vw.jpg"
            }
        }

        ListView {
            model: books

            delegate: ListThumbnailItem {
                thumbnailSource: Qt.resolvedUrl("covers/" + model.cover).toString()
                title: model.title
                subtitle: model.author
            }
        }
    }
    \endqml

    \sa ListItem, ListIconItem, ListActionItem
*/

Item {
    id: listItem

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::ListThumbnailItem::title
        The main text displayed on the menu item. This one is mandatory,
        and passing an empty string is undefined behavior.
    */
    property alias title: labels.title
    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::ListThumbnailItem::subtitle
        First small text under the \l title text. Optional.
    */
    property alias subtitle: labels.subtitle
    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::ListThumbnailItem::text
        Second small text under the \l subtitle text. Optional.
    */
    property alias text: labels.text
    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::ListThumbnailItem::moreText
        Third small text under the \l text text. Optional.
    */
    property alias moreText: labels.moreText

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::ListThumbnailItem::thumbnailSource
        Source string for the thumbnail element of the item. Will be resized to the proper
        thumbnail size.

        \sa thumbnailItem
    */
    property alias thumbnailSource: iconBox.iconSource
    /*!
        \qmlproperty Item QtQuickComponents.Mt1.0::ListThumbnailItem::thumbnailItem
        \c Item to be used as the thumbnail element. It is expected to be of the right
        size (48x48 pixels).
    */
    property alias thumbnailItem: iconBox.iconItem

    /*!
        The clicked() signal is emitted when the item is selected from the
        list. You can connect to this signal to perform the action
        associated with the item.
        \qml
            ListItem {
                title: "Application Settings"
                onClicked: pageStack.push(Qt.resolvedUrl("ApplicationSettingsPage.qml"))
            }
        \endqml

        \sa pressed, pressAndHold
    */
    signal clicked

    /*!
        The \c pressAndHold() signal is emitted when the item is being long pressed.
        You can connect to this signal to perform the action associated with the item
        in a similar way as \c clicked().

        \sa pressed, clicked
    */
    signal pressAndHold

    /*!
        \qmlproperty bool QtQuickComponents.Mt1.0::ListThumbnailItem::pressed

        (ReadOnly) Is \c true when the item is pressed

        \sa clicked, pressAndHold
    */
    readonly property bool pressed: mouseArea.pressed && mouseArea.containsMouse

    Loader {
        sourceComponent: listItem.pressed ? listItemPressedBackground : null
        anchors.fill: parent

        Component {
            id: listItemPressedBackground
            ListItemPressedBackground { }
        }
    }

    /*!
        Platform-specific property to define the style of the \c ListThumbnailItem.
        Note this property is not cross-platform.
    */
    property ListItemStyle style: ListItemStyle {}

    /*!
        \internal
        \deprecated use the \c style property instead
    */
    property alias platformStyle: listItem.style

    implicitWidth: ListView.view ? ListView.view.width : 320 - 2 * style.horizontalMargin
    implicitHeight: labels.height + 12

    ListIconBox {
        id: iconBox

        width: style.thumbnailSize
        height: style.thumbnailSize
        anchors {
            top: parent.top; topMargin: 6
            left: parent.left
        }
    }

    BaseListItem {
        id: labels
        style: listItem.style
        anchorOffset: onlyTitleVisible ? iconBox.height : (iconBox.height - listItem.style.subtitleHeight)
        anchors {
            top: iconBox.top; topMargin: 0
            left: iconBox.right; leftMargin: style.thumbnailMargin
            right: parent.right; rightMargin: style.textRightMargin
        }
    }

    MouseArea {
        id: mouseArea;
        anchors.fill: parent
        anchors.topMargin: 6
        anchors.bottomMargin: 6
        anchors.leftMargin: -style.horizontalMargin
        anchors.rightMargin: -style.horizontalMargin
        onClicked: {
            listItem.clicked();
        }
        onPressAndHold: {
            listItem.pressAndHold();
        }

        DebugRect{objectName: "mousearea"}
    }
}
