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
import "TextAreaHelper.js" as TextAreaHelper

Item {
    property Item editor
    property bool viewAutoScroll: true
    property real viewScrollMarginLeft: 20
    property real viewScrollMarginRight: 20
    property real viewScrollMarginTop: 20
    property real viewScrollMarginBottom: 20

    QtObject {
        id: internal

        property Flickable internalFlickable: TextAreaHelper.findFlickable(editor)
        property Flickable viewFlickable: internalFlickable ? TextAreaHelper.findFlickable(internalFlickable.parent) : null
        property bool active: editor.activeFocus

        onActiveChanged: {
            repositionInternalFlickable()
            repositionViewFlickable()
        }

        function repositionInternalFlickable() {
            if (active && internalFlickable)
                repositionFlickable(internalFlickable, 20, 20, 0, 0)
        }

        function repositionViewFlickable() {
            if (active && viewAutoScroll && viewFlickable)
                repositionFlickable(viewFlickable, viewScrollMarginLeft, viewScrollMarginRight, viewScrollMarginTop, viewScrollMarginBottom)
        }

        function repositionFlickable(flickable, marginLeft, marginRight, marginTop, marginBottom) {

            if (flickable.atXBeginning == undefined || !flickable.visible || !flickable.interactive ) return

            var direction = flickable.flickableDirection
            var movableVertically = (direction == Flickable.HorizontalAndVerticalFlick || direction == Flickable.VerticalFlick
                || (direction == Flickable.AutoFlickDirection && flickable.contentHeight > flickable.height))
            var movableHorizontally = (direction == Flickable.HorizontalAndVerticalFlick || direction == Flickable.HorizontalFlick
                || (direction == Flickable.AutoFlickDirection && flickable.contentWidth > flickable.width))

            if (!movableVertically && !movableHorizontally) return

            var cursorPosFlickable = flickable.mapFromItem(editor, editor.cursorRectangle.x, editor.cursorRectangle.y)

            if (movableHorizontally) {
                var diffLeft = cursorPosFlickable.x - marginLeft
                var diffRight = cursorPosFlickable.x + editor.cursorRectangle.width - flickable.width + marginRight
                if (diffLeft < 0)
                    flickable.contentX += diffLeft
                else if (diffRight > 0)
                    flickable.contentX += diffRight
            }

            if (movableVertically) {
                var diffTop = cursorPosFlickable.y - marginTop
                var diffBottom = cursorPosFlickable.y + editor.cursorRectangle.height - flickable.height + marginBottom
                if (diffTop < 0)
                    flickable.contentY += diffTop
                else if (diffBottom > 0)
                    // "Math.min" makes sure that the top of the cursor is always visible
                    // and prevents flickering if a single line of text is taller than the flickable
                    flickable.contentY += Math.min(diffTop, diffBottom)
            }
        }
    }

    onViewAutoScrollChanged: {
        internal.repositionViewFlickable()
    }

    Connections {
        target: internal.active ? editor : null
        onCursorRectangleChanged: {
            internal.repositionInternalFlickable()
            internal.repositionViewFlickable()
        }
    }

    Connections {
        target: internal.active ? internal.internalFlickable : null
        onHeightChanged: internal.repositionInternalFlickable()
        onWidthChanged: internal.repositionInternalFlickable()
        onContentHeightChanged: internal.repositionInternalFlickable()
        onContentWidthChanged: internal.repositionInternalFlickable()
    }

    Connections {
        target: (viewAutoScroll && internal.active) ? internal.viewFlickable : null
        onHeightChanged: internal.repositionViewFlickable()
        onWidthChanged: internal.repositionViewFlickable()
        onContentHeightChanged: internal.repositionViewFlickable()
        onContentWidthChanged: internal.repositionViewFlickable()
    }
}
