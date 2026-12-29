/****************************************************************************
**
** Copyright (C) 2011 Nokia Corporation and/or its subsidiary(-ies).
**
** This material, including documentation and any related
** computer programs, is protected by copyright controlled by
** Nokia Corporation. All rights are reserved. Copying,
** including reproducing, storing, adapting or translating, any
** or all of this material requires the prior written consent of
** Nokia Corporation. This material also contains confidential
** information which may not be disclosed to others without the
** prior written consent of Nokia Corporation.
**
****************************************************************************/
// Autor: Thomas Kaspar <thomas.kaspar@nokia.com>

import QtQuick 2.0
import QtQuickComponents.Mt.Style 1.0


Column {
    id: subItemsArea

    property variant model: undefined

    anchors {
        left: parent.left
        right: parent.right
    }
    height: childrenRect.height

    Repeater {
        id: itemsRepeater
        model: model
        delegate: Component {
            AutoLineWidget {
                dataObject: modelData
            }
        }
    }
}
