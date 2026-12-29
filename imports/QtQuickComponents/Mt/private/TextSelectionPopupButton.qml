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
    property alias iconSource: icon.source
    property real verticalPadding

    signal clicked

    width: 52
    height: 32 + 2 * verticalPadding

    MouseArea {
        id: mouse
        anchors {
            fill: parent
            topMargin: verticalPadding
            bottomMargin: verticalPadding
        }
        onClicked: {}
        onDoubleClicked: {}
        onPressAndHold: {}
        onReleased: { if (containsMouse) parent.clicked() }
    }

    Rectangle {
        visible: mouse.pressed && mouse.containsMouse
        color: Theme.accentColor
        anchors.fill: parent
    }

    Image {
        id: icon
        anchors.centerIn: parent
    }
}

