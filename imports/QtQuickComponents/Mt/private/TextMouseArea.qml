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
import "TextSelectionPopup.js" as Popup

// TODO: Pre-edit related stuff
//       - pressed and released handlers
//       - move InputMethodObserver here?

MouseArea {
    id: root

    property Item editor: parent

    enabled: !editor.inputMethodComposing

    Component.onDestruction: Popup.close(editor)

    onPressed: {
        internal.currentTouchPoint = mapToItem(editor, mouse.x, mouse.y)

        if (internal.currentTouchPoint.x < 0)
            internal.currentTouchPoint.x = 0

        if (internal.currentTouchPoint.y < 0)
            internal.currentTouchPoint.y = 0

        internal.handleMoved = false
        internal.pressedHandle = editor.activeFocus ? internal.handleForCurrentTouchPoint() : null

        if (internal.pressedHandle != null) {
            internal.handleGrabbed()
            // Position cursor at the pressed selection handle
            var tempStart = editor.selectionStart
            var tempEnd = editor.selectionEnd
            if (internal.pressedHandle == selectionBegin) {
                editor.cursorPosition = editor.selectionStart
                editor.select(tempEnd, tempStart)
            } else {
                editor.cursorPosition = editor.selectionEnd
                editor.select(tempStart, tempEnd)
            }
        }
    }

    onClicked: internal.onClicked()
    onDoubleClicked: internal.onClicked()

    onPressAndHold: {
        if (!editor.activeFocus) {
            editor.forceActiveFocus()
            internal.pressedHandle = internal.handleForCurrentTouchPoint()
        }
        clickTimer.stop()
        internal.tapCounter = 0
        internal.longTap = true
        if (!internal.handleMoved) {
            if (internal.pressedHandle == null) {
                // position the cursor under the long tap and make the cursor handle grabbed
                editor.select(editor.cursorPosition, editor.cursorPosition)
                editor.cursorPosition = editor.positionAt(internal.currentTouchPoint.x, internal.currentTouchPoint.y)
                internal.pressedHandle = selectionEnd
                if (editor.readOnly)
                    magnifier.hide()
                internal.handleGrabbed()
            }
            Popup.close(editor)
        }

        if (!editor.readOnly || internal.editorHasSelection) {
            Popup.close(editor)
            magnifier.show()
        }
    }

    onReleased: {
        magnifier.hide()

        if (internal.pressedHandle && (internal.handleMoved || internal.longTap))
            Popup.open(editor)

        preventStealing = false
        internal.forcedSelection = false
        internal.longTap = false
    }

    onPositionChanged: {
        internal.currentTouchPoint = mapToItem(editor, mouse.x, mouse.y)

        if (internal.pressedHandle != null) {
            var newPosition = editor.positionAt(internal.boundedTouchX, internal.boundedTouchY)
            if (newPosition >= 0 && newPosition != editor.cursorPosition) {
                if (internal.hasSelection) {
                    var anchorPos = internal.pressedHandle == selectionBegin ? editor.selectionEnd : editor.selectionStart
                    if (editor.selectionStart == editor.cursorPosition)
                        anchorPos = editor.selectionEnd
                    else if (editor.selectionEnd == editor.cursorPosition)
                        anchorPos = editor.selectionStart
                    editor.select(anchorPos, newPosition)
                } else {
                    editor.cursorPosition = newPosition
                }
                Popup.close(editor)
                magnifier.show()
                internal.handleMoved = true
            }
        }
    }

    Connections {
        target: screen
        onCurrentOrientationChanged: internal.updateSelectionHandles()
    }

    Connections {
        target: editor
        onWidthChanged: internal.updateSelectionHandles()
        onHeightChanged: internal.updateSelectionHandles()
        onHorizontalAlignmentChanged: internal.updateSelectionHandles()
        onFontChanged: internal.updateSelectionHandles()
        onTextChanged: if (Popup.isOpened(editor) && !Popup.isChangingText()) Popup.close(editor)
        onActiveFocusChanged: {
            // On focus loss dismiss menu and selection
            if (!editor.activeFocus) {
                Popup.close(editor)
                magnifier.hide()
                editor.select(editor.cursorPosition, editor.cursorPosition)
            }
        }
    }

    // Private
    QtObject {
        id: internal

        property bool forcedSelection: false
        property bool hasSelection: editorHasSelection || forcedSelection
        property bool editorHasSelection: editor.selectionStart != editor.selectionEnd
        property bool handleMoved: false
        property bool longTap: false
        property int tapCounter: 0
        property variant pressedHandle: null
        property variant currentTouchPoint: Qt.point(0, 0)
        property real boundedTouchX: Math.max(0, Math.min(editor.width, currentTouchPoint.x))
        property real boundedTouchY: Math.max(editor.cursorRectangle.height / 2,
            Math.min(editor.height - editor.cursorRectangle.height / 2, currentTouchPoint.y))

        function onClicked() {
            editor.forceActiveFocus()
            ++internal.tapCounter
            if (internal.tapCounter == 1) {
                internal.onSingleTap()
                clickTimer.start()
            } else if (internal.tapCounter == 2 && clickTimer.running) {
                internal.onDoubleTap()
                clickTimer.restart()
            } else if (internal.tapCounter == 3 && clickTimer.running) {
                internal.onTripleTap()
            }
        }

        function onSingleTap() {
            if (!internal.handleMoved) {
                // need to deselect, because if the cursor position doesn't change the selection remains
                // even after setting to cursorPosition
                editor.select(editor.cursorPosition, editor.cursorPosition)
                editor.cursorPosition = editor.positionAt(internal.currentTouchPoint.x, internal.currentTouchPoint.y)
                Popup.close(editor)
                if (!editor.readOnly)
                    Qt.inputMethod.show()
            }
        }

        function onDoubleTap() {
            // assume that the 1st click positions the cursor
            editor.selectWord()
            Popup.open(editor)
        }

        function onTripleTap() {
            editor.selectAll()
            Popup.open(editor)
        }

        function updateSelectionHandles() {
            selectionBegin.updateGeometry()
            selectionEnd.updateGeometry()
        }


        function handleGrabbed() {
            preventStealing = true
            internal.forcedSelection = internal.editorHasSelection
        }

        function handleForCurrentTouchPoint() {
            var pressed = null

            if (!editor.readOnly || editorHasSelection) { // to avoid moving the cursor handle in read only editor
                var pointBegin = editor.mapToItem(selectionBegin, currentTouchPoint.x, currentTouchPoint.y)
                var pointEnd = editor.mapToItem(selectionEnd, currentTouchPoint.x, currentTouchPoint.y)
                // Find out which handle is being moved
                if (selectionBegin.visible &&
                    selectionBegin.containsPoint(pointBegin))
                    pressed = selectionBegin
                if (selectionEnd.containsPoint(pointEnd) &&
                    (pressed == null || selectionEnd.distanceToPoint(pointEnd) < selectionBegin.distanceToPoint(pointBegin)))
                    pressed = selectionEnd
            }
            return pressed
        }
    }

    TextSelectionHandle {
        id: selectionBegin

        objectName: "SelectionBegin"
        editorPos: editor.selectionStart
        visible: internal.editorHasSelection
    }

    TextSelectionHandle { // also acts as the cursor handle when no selection
        id: selectionEnd

        objectName: "SelectionEnd"
        editorPos: editor.selectionEnd
        visible: true
        showImage: internal.hasSelection // show image only in selection mode
    }

    Magnifier {
        id: magnifier
        contentCenter: editor.mapToItem(null, internal.boundedTouchX, internal.boundedTouchY)
    }

    Timer {
        id: clickTimer

        interval: 400
        repeat: false
        onTriggered: {
            running = false
            internal.tapCounter = 0
        }
    }
}
