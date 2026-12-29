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
import QtQuickComponents.Mt.Theme 1.0
import "ImageProvider.js" as ImageProvider

Item {
    id: root

    property bool active: false
    property alias text: handText.text

    width: activeBackground.width
    height: activeBackground.height

    Image {
        anchors.centerIn: parent
        source: ImageProvider.toImageUrl("qgm_timepicker_background_am_ampm_" + __style.themeString)
        opacity: activeBackground != 1.0
    }

    ColorizedImage {
        id: activeBackground
        anchors.centerIn: parent
        source: ImageProvider.toImageUrl("qgm_timepicker_background_ampm_pressed_" + __style.themeString)
        opacity: 0
    }

    Text {
        id: handText
        anchors.centerIn: parent
        text: "AM"
        color: text=="PM"?"black":"white"
        font.family: Theme.fontFamilyLight
        font.pixelSize: Theme.fontSizeMedium
    }

    states: State {
        name: "active"; when: root.active
        PropertyChanges { target: activeBackground; opacity: 1 }
        PropertyChanges { target: handText; color: "white" }
    }

    transitions:  Transition {
        from: "active"
        PropertyAnimation { properties: "opacity"; duration: 500; easing.type: Easing.OutCubic }
        ColorAnimation { duration: 500 }
    }
}
