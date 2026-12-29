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

Item {
    id: root

    property int editorPos: 0 //character position of the handle in the editor document
    property Item editor: parent.editor
    property alias showImage: image.visible

    function containsPoint(point) {
        return touchArea.x < point.x && point.x < touchArea.x + touchArea.width
            && touchArea.y < point.y && point.y < touchArea.y + touchArea.height
    }

    function distanceToPoint(point) {
        // uses manhattan distance function
        var center = Qt.point(width / 2, height / 2)
        return Math.abs(point.x - center.x) + Math.abs(point.y - center.y)
    }

    function updateGeometry() {
        var cursorRect = root.editor.positionToRectangle(editorPos)
        var mappedPos = root.editor.mapToItem(root.parent, cursorRect.x, cursorRect.y)
        root.x = mappedPos.x
        root.y = mappedPos.y
        root.width = cursorRect.width
        root.height = cursorRect.height
    }

    onEditorPosChanged: root.updateGeometry()

    // This could be an Item, but it’s a Rectangle for debugging purposes.
    Rectangle {
        id: touchArea

        anchors.centerIn: root
        width: 40
        height: Math.max(40, image.height)

        visible: false // set to true for debugging
        color: root.objectName == "SelectionEnd" ? "#10ff0000" : "#1000ff00"
        border.color: root.objectName == "SelectionEnd" ? "#ff0000" : "#00ff00" 
        border.width: 1
    }

    Rectangle {
        id: image
        width: 2; height: editor.cursorRectangle.height
        color: Theme.accentColor
        anchors {
            left: root.objectName == "SelectionEnd" ? root.right : undefined
            right: root.objectName == "SelectionBegin" ? root.left : undefined
            margins: -editor.cursorRectangle.width
            verticalCenter: root.verticalCenter
        }
    }
}
