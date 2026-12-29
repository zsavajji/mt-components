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
import "VisibilityGroup.js" as Private

/*!
    \qmlclass VisibilityGroup
    \inherits QtObject
    \inqmlmodule QtQuickComponents.Mt 1.0
    \brief A component to manage the visibility of children.
    \since 1.0
    \internal
*/

QtObject {
    id: root

    property Item container
    property variant allItems: []
    property variant visibleItems: []

    signal itemAdded(variant item)
    signal itemRemoved(variant item)

    /*! \internal */
    onContainerChanged: {
        if (Private.self !== undefined)
            console.log("WARNING: VisibilityGroup does not support dynamic container changes.");
        Private.create(container, {
            itemAdded: function(item) {
                root.allItems = Private.allItems;
                root.itemAdded(item);
            },
            itemRemoved: function(item) {
                root.allItems = Private.allItems;
                root.itemRemoved(item);
            },
            visibleItemsChanged: function(items) {
                root.visibleItems = items;
            }
        });
    }

    /*! \internal */
    Component.onDestruction: Private.destroy()
}
