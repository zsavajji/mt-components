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

.pragma library

var sharedPopup = null

function init(item)
{
    if (sharedPopup != null)
        return true

    var root = item
    while (root.objectName != "windowContent" && root.parent)
        root = root.parent

    // create root popup
    var component = Qt.createComponent("TextSelectionPopup.qml")

    // due the pragma we cannot access Component.Ready
    if (component)
        sharedPopup = component.createObject(root)

    return sharedPopup != null
}

/*
  Open a shared text selection popup for a given editor item.

  All operations and changes will be binded to the
  given item.
*/
function open(editor)
{
    if (!editor)
        return false

    if (!init(editor))
        return false

    // need to set before checking capabilities
    sharedPopup.editor = editor

    if (sharedPopup.valid)
        sharedPopup.__visible = true
    else
        sharedPopup.editor = null

    return sharedPopup.editor != null
}

/*
  Close the shared text selection popup for a given editor item.
*/
function close(editor)
{
    if (!sharedPopup || !editor || sharedPopup.editor != editor)
        return false

    return closePopup(sharedPopup)
}

/*
  Check if the shared text selection popup is opened for the
  given editor item.
*/
function isOpened(editor)
{
    return (sharedPopup && sharedPopup.editor == editor)
}

/*
  Check if the text selection popup is in the middle of a text
  change operation.
*/
function isChangingText()
{
    return (sharedPopup && sharedPopup.__internal.changingText)
}

/*
  Close a given text selection popup.
*/
function closePopup(popup)
{
    if (popup == null || popup.editor == null)
        return false

    popup.__visible = false
    popup.editor = null
    return true
}

/*
  Adjust text selection popup position to fit in the visible area.

  If no argument is passed, it will adjust the shared
  text selection popup position if already initialized.
*/
function adjustPosition(popup)
{
    if (popup === undefined)
        popup = sharedPopup

    if (popup == null)
        return

    var editor = popup.editor
    var content = popup.__internal
    var viewport = content.parent
    var flickable = content.internalFlickable

    if (viewport == null || editor == null)
        return

    var mid = content.width / 2

    var startRect = editor.positionToRectangle(editor.selectionStart)
    var endRect = editor.positionToRectangle(editor.selectionEnd)
    var startPos = viewport.mapFromItem(editor, startRect.x, startRect.y)
    var endPos = viewport.mapFromItem(editor, endRect.x, endRect.y)
    var flickablePos = flickable.mapToItem(viewport, 0, 0)

    // add two pixels to flickable borders (that's the minimum clip)
    content.selectionVisible =
        startPos.x <= flickablePos.x + flickable.width + 2 &&
        startPos.y <= flickablePos.y + flickable.height + 2 &&
        endPos.x + endRect.width >= flickablePos.x - 2 &&
        endPos.y + endRect.height >= flickablePos.y - 2

    if (!content.selectionVisible)
        return;

    startPos.x = Math.max(flickablePos.x, startPos.x)
    startPos.y = Math.max(flickablePos.y, startPos.y)
    endPos.x = Math.min(flickablePos.x + flickable.width, endPos.x + endRect.width)
    endPos.y = Math.min(flickablePos.y + flickable.height, endPos.y + endRect.height)

    var px = startPos.x + (endPos.x - startPos.x) / 2 - mid
    var py = startPos.y - content.height

    var HOR_MARGIN = 4

    content.x = Math.min(Math.max(px, HOR_MARGIN), viewport.width - content.width - HOR_MARGIN)

    if (py + content.arrowHeight > 0) {
        content.y = py
        content.arrowDown = true
    } else if (content.height - content.arrowHeight < endPos.y) {
        content.y = -content.arrowHeight
        content.arrowDown = true
    } else {
        content.y = endPos.y
        content.arrowDown = false
    }

    var boundX = mid - 16
    content.arrowOffset = Math.min(Math.max(-boundX, px - content.x), boundX)
}

function geometry()
{
    if (sharedPopup == null)
        return Qt.rect(0, 0, 0, 0)

    var content = sharedPopup.__internal
    // N9 port: in the popup's parent, "windowContent", the item InverseMouseArea reports its
    // points in. It was the scene, the same only in an unrotated, unscaled window.
    var globalPos = sharedPopup.mapToItem(sharedPopup.parent, content.x, content.y)
    return Qt.rect(globalPos.x, globalPos.y + content.arrowHeight, content.width, content.height - 2 * content.arrowHeight)
}
