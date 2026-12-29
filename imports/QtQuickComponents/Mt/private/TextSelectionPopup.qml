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
import QtQuickComponents.Mt 1.0        // libcomponentsplugin.so
import "../Style"
import "../shadereffects"
import "TextAreaHelper.js" as TextAreaHelper
import "TextSelectionPopup.js" as Private

Item {
    id: root

    property Item editor: null
    property bool valid: internal.canCut || internal.canCopy || internal.canPaste
    property TextSelectionPopupStyle style: TextSelectionPopupStyle {}
    property alias platformStyle: root.style // deprecated (use "style" property)

    // Work-around for QTBUG-21934:
    // - Use a "pseudo visibility flag" instead of the real one. This way
    //   the OpacityMask shader is always visible and reacts to popup size
    //   changes properly.
    property bool __visible: false
    property alias __internal: internal

    anchors.fill: parent

    Component.onDestruction: {
        // clear the global .js object
        // this could be removed once we're in multiprocess environment
        if (root == Private.sharedPopup)
            Private.sharedPopup = null
    }

    Item {
        id: internal
        width: row.width
        height: row.height

        property alias arrowHeight: arrow.height
        property real arrowOffset: 0 // modified by TextSelectionPopup.js
        property bool arrowDown: true // modified by TextSelectionPopup.js
        property bool selectionVisible: true // modified by TextSelectionPopup.js
        property bool changingText: false
        property real contentOpacity: 0.0

        property bool canCut: internal.canCopy && !editor.readOnly
        // TextEdit will have echoMode == null
        property bool canCopy: editor && editor.selectedText != "" && (editor.echoMode == null || editor.echoMode == TextInput.Normal)
        property bool canPaste: editor && (editor.canPaste && !editor.readOnly)

        property Flickable internalFlickable: TextAreaHelper.findFlickable(editor)
        property Flickable viewFlickable: internalFlickable ? TextAreaHelper.findFlickable(internalFlickable.parent) : null

        z: Number.MAX_VALUE - 1

        onWidthChanged: if (__visible) Private.adjustPosition(root)
        onHeightChanged: if (__visible) Private.adjustPosition(root)

        Item {
            id: popupBackground
            anchors.fill: row
            opacity: internal.contentOpacity
            Rectangle {
                radius: 10
                anchors {
                    fill: parent
                    topMargin: arrow.height
                    bottomMargin: arrow.height
                }
                color: style.backgroundColor
            }
            Item {
                id: arrowItem
                width: arrow.width
                height: parent.height
                anchors {
                    centerIn: parent
                    horizontalCenterOffset: internal.arrowOffset
                }
                transform: Scale { yScale: internal.arrowDown ? 1 : -1; origin.y: arrowItem.height / 2 }
                Image {
                    id: arrow
                    source: style.arrow
                    anchors {
                        bottom: parent.bottom
                        horizontalCenter: parent.horizontalCenter
                    }
                }
            }
        }

        Row {
            id: row
            opacity: internal.contentOpacity
            visible: opacity > 0 // N9 port: transparent buttons still take touches in Qt 5

            TextSelectionPopupButton {
                verticalPadding: arrow.height
                iconSource: style.cutIcon
                visible: internal.canCut
                onClicked: {
                    internal.changingText = true
                    editor.cut()
                    internal.changingText = false
                    Private.closePopup(root)
                }
            }

            TextSelectionPopupButton {
                verticalPadding: arrow.height
                iconSource: style.copyIcon
                visible: internal.canCopy
                onClicked: {
                    editor.copy()
                    Private.closePopup(root)
                }
            }

            TextSelectionPopupButton {
                verticalPadding: arrow.height
                iconSource: style.pasteIcon
                visible: internal.canPaste
                onClicked: {
                    internal.changingText = true
                    // TODO: Pre-edit stuff here?
                    editor.paste()
                    internal.changingText = false
                    Private.closePopup(root)
                }
            }
        }
        OpacityMask {
            sourceItem: row
            maskItem: popupBackground
            anchors.fill: row
        }
    }

    states: [
        State {
            name: "opened"
            when: __visible && internal.selectionVisible
            PropertyChanges { target: internal; contentOpacity: 1.0 }
        }
    ]

    transitions: Transition {
        from: ""
        to: "opened"
        SequentialAnimation {
            PauseAnimation { duration: 100 }
            ScriptAction { script: Private.adjustPosition(root) }
            NumberAnimation {
                target: internal
                property: "contentOpacity"
                duration: 280
                easing.type: Easing.OutQuad
            }
        }
    }

    Connections {
        target: __visible ? internal.internalFlickable : null
        onContentXChanged: Private.adjustPosition(root)
        onContentYChanged: Private.adjustPosition(root)
    }

    Connections {
        target: __visible ? internal.viewFlickable : null
        onContentXChanged: Private.adjustPosition(root)
        onContentYChanged: Private.adjustPosition(root)
    }

    Connections {
        target: screen
        onCurrentOrientationChanged: Private.adjustPosition(root)
    }
}
