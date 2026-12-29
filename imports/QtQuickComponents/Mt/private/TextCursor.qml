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

Rectangle {
    property variant cursorRectangle: parent.cursorRectangle

    width: 2
    color: Theme.accentColor
    opacity: (parent.activeFocus && !parent.readOnly && parent.selectionStart == parent.selectionEnd) ? 1.0 : 0.0

    onCursorRectangleChanged: {
        visible = true
        blinkingTimer.restart()
    }

    Timer {
        id: blinkingTimer
        running: parent.parent.activeFocus
        repeat: true
        interval: 500
        onTriggered: parent.visible = !parent.visible
        // makes sure cursor is initially visible (i.e. when the editor gains focus)
        onRunningChanged: parent.visible = running
    }
}

