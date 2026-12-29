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
import "TextSelectionPopup.js" as Popup
import com.nokia.meego 2.0 as MeeGo // InverseMouseArea (was in Mt's C++ plugin)

MeeGo.InverseMouseArea {

    property Item editor

    function rectContainsPoint(rect, x, y) {
        return rect.x < x && x < rect.x + rect.width
            && rect.y < y && y < rect.y + rect.height
    }

    function clickedOnPopup(mouseX, mouseY) {
        return Popup.isOpened(editor) && rectContainsPoint(Popup.geometry(), mouseX, mouseY)
    }

    function clickedOnInputPanel(mouseX, mouseY) {
        return Qt.inputMethod.visible && rectContainsPoint(Qt.inputMethod.keyboardRectangle, mouseX, mouseY)
    }

    enabled: editor && editor.activeFocus

    onClickedOutside: {
        if (!(clickedOnPopup(mouseX, mouseY) || clickedOnInputPanel(mouseX, mouseY))) {
            editor.focus = false
        }
    }
}
