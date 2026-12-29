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
import "Style"
import "private"

/*!
    \qmlclass ListActionItem
    \inherits ListItem
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup list-items
    \since QtQuickComponents.Mt 1.0

    \brief A general purpose text + action element to use within or outside a ListView.

    \qml
    Column {
        ListActionItem {
            title: "A switchable setting"
            actionItem: Switch {
                checked: settings.someSetting
                onCheckedChanged: settings.someSetting = checked
            }
        }

        Rectangle {
            id: separator
            height: 1
            width: page.width
            color: Theme.accentColor
        }

        ExclusiveGroup { id: eg }

        ListActionItem {
            title: "An exclusive option 1"
            actionItem: RadioButton {
                exclusiveGroup: eg
                checked: settings.someOption === 1
                onCheckedChanged: if (checked) settings.someOption = 1
            }
        }

        ListActionItem {
            title: "An exclusive option 2"
            actionItem: RadioButton {
                exclusiveGroup: eg
                checked: settings.someOption === 2
                onCheckedChanged: if (checked) settings.someOption = 2
            }
        }

        ListActionItem {
            title: "An exclusive option 3"
            actionItem: RadioButton {
                exclusiveGroup: eg
                checked: settings.someOption === 3
                onCheckedChanged: if (checked) settings.someOption = 3
            }
        }
    }
    \endqml

    \sa ListItem, ListIconItem, ListThumbnailItem
*/

ListItem {
    id: listItem

    /*!
        \c Item to be used as the action element.
    */
    property Item actionItem: null

    /*! \internal */
    onActionItemChanged: {
        if (!actionItem)
            return
        actionItem.parent = listItem
        actionItem.anchors.verticalCenter = listItem.top
        actionItem.anchors.verticalCenterOffset = Qt.binding(function() { return listItem.style.titlesVerticalCenterOffset })
        actionItem.anchors.right = listItem.right
    }

    style.textRightMargin: actionItem && actionItem.visible? 16 + actionItem.width : 0
}
