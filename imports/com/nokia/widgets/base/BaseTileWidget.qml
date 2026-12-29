/****************************************************************************
**
** This file defines the generic horisontal widget. Mainly used in lists.
**
** Copyright (C) 2011 Nokia Corporation and/or its subsidiary(-ies).
**
** This material, including documentation and any related
** computer programs, is protected by copyright controlled by
** Nokia Corporation. All rights are reserved. Copying,
** including reproducing, storing, adapting or translating, any
** or all of this material requires the prior written consent of
** Nokia Corporation. This material also contains confidential
** information which may not be disclosed to others without the
** prior written consent of Nokia Corporation.
**
****************************************************************************/
// Owner: Mariana Isac; Version: 0.1; Creation date: 21.07.2011
// Autor: Oleksii Serdiuk <oleksii.serdiuk@nokia.com>

import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import QtQuickComponents.Mt.Theme 1.0
import "../UIConstants.js" as UI

/*!
    \ingroup widgets
    \inqmlmodule com.nokia.widgets.base 1.0
    \since 1.0
    \inherits Item
    \brief Base for implementing tile widgets for JSON DB objects.

    \chapter General Information

    BaseTileWidget is not intended to be used in applications directly
    (but it can be). It is intended to be used as a base to create new
    widgets. It provides a common set of functionality needed by
    widgets.

    Basically BaseTileWidget lays out its fields according to the
    toolkit and provides the essential signals and functionality for
    implementing your own widgets.

    See \l {Using BaseLineWidget to Create Your Own Widgets} for
    tutorial on how to create your own widgets.

 */

Rectangle {
    id: root

    /*!
        This property holds the text to be shown in the first line of
        the widget.

        \sa subtitle, text
     */
    property alias title: _title.text
    /*!
        This property holds the text to be shown in the second line of
        the widget.

        \sa title, text
     */
    property alias subtitle: _subtitle.text

    /*!
        This property holds url path to tile background image.
     */
    property alias image: _image.source
    //! Path to the shortcut icon
//    property alias shortcut: _shortcut.source

    /*!
        This property holds JSON object to be displayed by the widget.

        Not used by BaseLineWidget itself.
        Ment for use in actual widget implementations.
     */
    property variant dataObject
    /*!
        Indicates whether the default actions propvided by the widget
        are executed.

        This property controls whether defaultClickAction signal is
        fired.

        \sa defaultClickAction
    */
    property bool defaultActionsEnabled: true

    /*!
        This signal is emitted when user clicks any part of the widget
        except shortcut area.

        \sa pressAndHold, shortcutClicked
     */
    signal clicked()
    /*!
        \preliminary

        This signal is emitted when user clicks shortcut area of the
        widget if shortcut is set.

        \warning There is no shortcut in the current widget design.
        This signal is never fired at this moment and may be removed in
        future.

        \sa shortcut, shortcutPressAndHold
     */
    signal shortcutClicked()
    /*!
        This signal is fired when user makes long press in any part of
        the widget except shortcut area. Please, refer to
        \l MouseArea::onPressAndHold documentation to get the length of
        pressing time when it's starts to be considered as long press.

        \sa clicked, shortcutPressAndHold, MouseArea::onPressAndHold
     */
    signal pressAndHold()
    /*!
        \preliminary

        This signal is fired when user makes long press in shortcut
        area of the widget if shortcut is set. Please, refer to
        \l MouseArea::onPressAndHold documentation to get the length of
        pressing time when it's starts to be considered as long press.

        \warning There is no shortcut in the current widget design.
        This signal is never fired at this moment and may be removed in
        future.

        \sa shortcut, shortcutClicked, MouseArea::onPressAndHold
     */
    signal shortcutPressAndHold()

    /*!
        This signal is fired together with clicked() signal if
        defaultActionsEnabled property is set to \c true. It is
        intended to be used by developers to provide default actions
        for their widgets that can be disabled.

        \sa defaultShortcutAction, defaultActionsEnabled, clicked
     */
    signal defaultClickAction()
    onClicked: {
        if (defaultActionsEnabled)
            root.defaultClickAction();
    }
    /*!
        \preliminary

        This signal is fired together with shortcutClicked() signal if
        defaultActionsEnabled property is set to \c true. It is
        intended to be used by developers to provide default actions
        for their widgets that can be disabled.

        \warning There is no shortcut in the current widget design.
        This signal is never fired at this moment and may be removed in
        future.

        \sa defaultClickAction, defaultActionsEnabled, shortcutClicked
     */
    signal defaultShortcutAction()
    onShortcutClicked: {
        if (defaultActionsEnabled)
            root.defaultShortcutAction();
    }

    width: UI.WIDGET_TILE_WIDTH
    height: UI.WIDGET_TILE_HEIGHT
    radius: UI.WIDGET_TILE_CORNER_RADIUS
    color: Theme.accentColor
    clip: true

    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
        onPressAndHold: root.pressAndHold()
    }

    Image {
        id: _image

        // Kind of intelectual detection whether we need to scale image or not
        property bool rescale: ((sourceSize.width > parent.width) && (sourceSize.height > parent.height))
        anchors {
            fill: rescale ? parent : null
            centerIn: rescale ? null : parent
        }
        fillMode: Image.PreserveAspectCrop
        smooth: true
    }

    Rectangle {
        height: (_subtitle.text !== "") ? UI.WIDGET_TILE_TEXT_HEIGHT_2LINE : UI.WIDGET_TILE_TEXT_HEIGHT_1LINE
        visible: (_title.text !== "") || (_subtitle.text !== "")
        radius: root.radius
        gradient: Gradient {
            GradientStop {
                position: 0;
                color: "transparent";
            }
            GradientStop {
                position: 0.6;
                color: "#000000";
            }
        }
        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }

        Text {
            id: _title
            color: UI.WIDGET_TILE_TEXT_FONT_COLOR
            elide: Text.ElideRight
            font {
                family: UI.WIDGET_TILE_TITLE_FONT_FAMILY
                pixelSize: UI.WIDGET_TILE_TITLE_FONT_SIZE
            }
            anchors {
                left: parent.left
                leftMargin: UI.WIDGET_TILE_TEXT_HMARGIN
                right: parent.right
                rightMargin: UI.WIDGET_TILE_TEXT_HMARGIN
                baseline: parent.bottom
                baselineOffset: {
                    if (_subtitle.text === "")
                        return -UI.WIDGET_TILE_TEXT_BMARGIN
                    else
                        return -(UI.WIDGET_TILE_TEXT_BMARGIN + UI.WIDGET_TILE_TEXT_LINE_HEIGHT)
                }
            }
        }
        Text {
            id: _subtitle
            color: UI.WIDGET_TILE_TEXT_FONT_COLOR
            elide: Text.ElideRight
            font {
                family: UI.WIDGET_TILE_SUBTITLE_FONT_FAMILY
                pixelSize: UI.WIDGET_TILE_SUBTITLE_FONT_SIZE
            }
            anchors {
                left: parent.left
                leftMargin: UI.WIDGET_TILE_TEXT_HMARGIN
                right: parent.right
                rightMargin: UI.WIDGET_TILE_TEXT_HMARGIN
                baseline: parent.bottom
                baselineOffset: -UI.WIDGET_TILE_TEXT_BMARGIN
            }
        }
    }
}
