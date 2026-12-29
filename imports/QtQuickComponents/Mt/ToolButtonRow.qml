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
import "private"
import "Style"

/*!
    \qmlclass ToolButtonRow
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \since 1.0

    \brief A Row to hold ToolButtons

    Simply a \l{http://doc.qt.nokia.com/latest/qml-row.html}{Row} inside an \l{http://doc.qt.nokia.com/latest/qml-item.html}{Item}, but in practice it usually contains
    \l{ToolButton}s, for example there could be "OK" and "Cancel" buttons
    at the bottom of a pop-up dialog.

    The Row will be centered within the Item, so with two ToolButtons,
    they will be clustered together (with default spacing between them)
    in the center of the space which ToolButtonRow is given.
*/
Item {
    id: toolButtonRow

    /*!
        Horizontal spacing between items within the Row
    */
    property alias spacing: row.spacing

    /********************** PRIVATE *************************/
    /*! \internal */
    property ToolButtonStyle style: ToolButtonStyle {}
    /*! \internal */
    default property alias data: row.data
    /*! \internal */
    property bool __buttonRow: true // Layout hint used by ToolBarLayout

    width: style.buttonWidthLarge
    height: style.buttonHeight

    Row {
        id: row
        spacing: style.buttonRowSpacing
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: style.buttonRowLeftMargin
        anchors.rightMargin: style.buttonRowRightMargin
        anchors.verticalCenter: parent.verticalCenter
    }

    VisibilityGroup {
        id: group
        container: row
        onVisibleItemsChanged: {
            visibleItems.forEach(function(item, i) {
                if (item.contentFitWidth !== undefined && visibleItems.length === 1)
                    item.width = item.contentFitWidth;
                else
                    item.width = toolButtonRow.style.buttonWidthSmall;
            });
        }
    }
}
