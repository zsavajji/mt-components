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
import QtQuick.Window 2.2 as QtWindow
import "private/Screen.js" as Screen

/*!
  \internal

  Screen provides information about orientation and geometry

  N9 port: Meltemi's QmlRuntime (WindowProperties) is gone. The screen is the item the app's
  Window sits in (the showcase's 320x569 area, scaled 1.5x), or the QQuickWindow without one.
  The showcase supplies currentOrientation and applies allowedOrientations to the device.
*/

Item {
    id: root
    // parent is Mt's Window, its parent the area the app runs in
    property Item __area: parent && parent.parent ? parent.parent : null
    property size __size: __area ? Qt.size(__area.width, __area.height)
                                 : Qt.size(QtWindow.Window.width, QtWindow.Window.height)

    property int currentOrientation: Screen.Portrait
    property alias allowedOrientations: windowProps.supportedOrientations
    property alias currentGeometry: windowProps.currentGeometry
    property alias targetGeometry: windowProps.targetGeometry

    property real currentGeometryWidth: windowProps.screenSize.width // N9 port: real, 854 / 1.5 is 569.33
    property real currentGeometryHeight: windowProps.screenSize.height
    property int currentGeometryX: 0
    property int currentGeometryY: 0

    property bool orientationLocked: false

    rotation: 0

    // real width & height of the screen
    width: windowProps.screenSize.width
    height: windowProps.screenSize.height

    property alias windowProperties: windowProps

    visible: false

    QtObject {
        id: windowProps
        property size screenSize: root.__size
        property rect currentGeometry: Qt.rect(0, 0, screenSize.width, screenSize.height)
        property rect targetGeometry: currentGeometry
        property int supportedOrientations: Qt.PortraitOrientation | Qt.LandscapeOrientation | Qt.InvertedLandscapeOrientation
        property bool statusBarEnabled: true
    }

    function setAllowedOrientations(value) {
        windowProps.supportedOrientations = value
    }
}
