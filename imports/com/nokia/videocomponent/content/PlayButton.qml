/****************************************************************************
**
** Copyright (C) 2011 Nokia Corporation and/or its subsidiary(-ies).
** All rights reserved.
**
** This file is part of the Meltemi project, do not distribute
**
****************************************************************************/

import QtQuick 2.0
import QtQuickComponents.Mt 1.0

Item {
    id: button
    objectName: "button"

    property string bgImagePath
    property string imagePath
    property string pressedImagePath

    property int imageSize: 0

    property real buttonOpacityEnabled: 1.0
    property real buttonOpacityDisabled: 0.3

    signal clicked

    Image {
        id: bgButtonImage
        objectName: "bgButtonImage"

        anchors {
            verticalCenter: button.verticalCenter;
            horizontalCenter: button.horizontalCenter
        }

        width: button.width
        height: button.height
        source: bgImagePath
    }

    //TODO: Change to Image if video icons are not colorized as blue.
    ColorizedImage {
        id: buttonImage
        objectName: "buttonImage"

        anchors {
            verticalCenter: button.verticalCenter;
            horizontalCenter: button.horizontalCenter
        }

        width: imageSize
        height: imageSize
        source: mouseRegion.pressed ? pressedImagePath : imagePath
        opacity: enabled ? buttonOpacityEnabled : buttonOpacityDisabled
    }

    MouseArea {
        id: mouseRegion
        objectName: "mouseRegion"

        anchors.fill: button

        onClicked: {
            button.clicked()
        }
    }
}

