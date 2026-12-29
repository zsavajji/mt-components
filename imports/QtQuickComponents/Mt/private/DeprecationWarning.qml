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
import "DeprecationWarning.js" as JS

/*
    // Usage:
    DeprecationWarning {
        target: window
        propertyName: "showToolBar"
        value: true
        message: "ApplicationWindow.showToolbar is deprecated. Access Page.toolBar instead."
        onValueChanged: {
            if (pageStack.currentItem && pageStack.currentItem.toolBar)
                pageStack.currentItem.toolBar.showToolBar = value
        }
    }
*/

Rectangle {
    id: root
    property int margin: 7
    property alias timeout: hideTimer.interval

    x: margin
    width: parent.width - (margin * 2)
    height: text.height + (margin * 2)
    radius: 4
    color: "#ff3030"
    opacity: 0
    visible: opacity > 0 // N9 port: transparent items still take touches in Qt 5
    Behavior on opacity {PropertyAnimation{}}

    property Item target
    property string propertyName: ""
    property string message
    property variant value
    property bool shown: false
    property int slot: -1

    Text {
        id: text
        text: message
        x: parent.margin
        y: parent.margin
        width: parent.width - (parent.margin * 2)
        height: paintedHeight
        wrapMode: Text.Wrap
    }

    function findRoot() {
        var next = parent;

        if (next != null) {
            while (next.parent) {
                if (next.objectName == "appWindowContent" ||
                    next.objectName == "windowContent" ) {
                    break
                }

                next = next.parent;
            }
        }
        return next;
    }

    function showWarning()
    {
        if (propertyName !== "")
            value = target[propertyName] // N9 port: was signal valueChanged(value), which Qt 5 refuses
                                         // next to the property's own change signal
        if (shown)
            return

        shown = true
        parent = findRoot()
        slot = JS.getAvailableSlot()
        y = JS.getSlotY(slot, height, margin)
        opacity = 0.9
        hideTimer.running = true
    }

    Timer {
        id: startTimer
        interval: 500
        onTriggered: showWarning()
    }

    Timer {
        id: hideTimer
        interval: 4000
        onTriggered: {
            opacity = 0
            if (slot !== -1)
                JS.freeSlot(slot)
        }
    }

    MouseArea {
        anchors.fill: parent
        // Let mouse events through to not
        // break auto-tests:
        onClicked: mouse.accepted = false
        onReleased: mouse.accepted = false
        onPressed: {
            parent.opacity = 0
            mouse.accepted = false
        }
    }

    Connections {
        target: root.target
        Component.onDestruction: {
            root.parent = target
            if (propertyName !== "")
                target[__propertyNameChangedStr].disconnect(showWarning)
            if (slot !== -1)
                JS.freeSlot(slot)
        }
    }

    // Work-around JS Crash:
    property string __propertyNameChangedStr: propertyName + "Changed"

    Component.onCompleted: {
        if (propertyName === "" || value !== target[propertyName])
            startTimer.running = true
        else
            target[__propertyNameChangedStr].connect(showWarning)
    }
}
