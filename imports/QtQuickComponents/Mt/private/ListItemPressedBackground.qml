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
import "ImageProvider.js" as ImageProvider

Rectangle {
    anchors.fill: parent
    anchors.leftMargin: -Theme.paddingMedium
    anchors.rightMargin: -Theme.paddingMedium

    color: "#ececec"

    Image {
        width: parent.width
        source: ImageProvider.toImageUrl("light-listitem-down-dropshadow")
        anchors.top: parent.top
    }
    Image {
        width: parent.width
        source: ImageProvider.toImageUrl("light-listitem-down-dropshadow")
        anchors.bottom: parent.bottom
        rotation: 180
    }
}
