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
import "private/ToolBarLayout.js" as Layout
import "private"

/*!
    \qmlclass ToolBarLayout
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \since 1.0

    \brief A container with automatic layout appropriate for ToolBar items.

    ToolBarLayout is the default item inside ToolBar, and should not be
    used elsewhere. It is kept availble to be backwards compatible with
    the old Page.tools API.
*/

Item {
    id: root

    /*! \internal */
    default property alias data: row.data
    /*! \internal */
    property alias __contentItem: row
    /*! \internal */
    property bool __hasBackIcon: false
    /*! \internal */
    property Item __parentLayout: null
    /*! \internal */
    property alias __visibilityGroup: group

    width: visible && parent ? parent.width : 0
    height: visible && parent ? parent.height : 0

    Row {
        id: row
        anchors.top: parent.top
        anchors.bottom: parent.bottom
    }

    VisibilityGroup {
        id: group
        container: row
        onItemAdded: {
            item.anchors.verticalCenter = row.verticalCenter;
        }
    }

    /*! \internal */
    Component.onCompleted: Layout.create(root)
    /*! \internal */
    Component.onDestruction: Layout.destroy()
}
