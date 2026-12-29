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
import QtQml 2.15 // Binding.restoreMode


Item {
    id: root

    // Public
    property int circleLength: 100
    property int rounds: 1
    property int value: 0  // [0, circleLength * rounds)
    property int ticks: circleLength
    property bool amMode: false

    property alias amSource: amBackground.source
    property alias pmSource: pmBackground.source
    property alias activeSource: activeBackground.source

    property alias text: handText.text

    property bool active: false
    property real mouseOffset: 0

    // Private
    property real __offset: 0
    property real __tickOffset: 0
    property int __oldValue: 0

    property string __displayValue: ""

    width: amBackground.width
    height: amBackground.height

    onMouseOffsetChanged: {
        if (mouseOffset > 0.5)
            __offset += mouseOffset - 1.0;
        else if (mouseOffset < - 0.5)
            __offset += mouseOffset + 1.0;
        else
            __offset += mouseOffset;

        if (Math.abs(__tickOffset - __offset) > 0.7 / ticks) {
            __tickOffset = Math.round(__offset * ticks) / ticks;
            // Internal __tickOffset is updated while circle is active
            // Thus, we need to limit value range to the acceptable values.
            var tmpValue = __tickOffset * circleLength;

            // On second around onwards to clockwise from press
            if (tmpValue >= circleLength * rounds)
                value = tmpValue % (circleLength * rounds);

            // On second around onwards to counter clockwise from press
            else if (tmpValue < 0) {
                // On negative rotation direction always substracting except on zero position.
                var subtrahend = tmpValue % (circleLength * rounds);
                value = subtrahend == 0 ? subtrahend : circleLength * rounds + subtrahend;
            }

            // In the first round from press (clockwise/counter clockwise)
            else
                value = tmpValue;
        }
    }

    onValueChanged: {
        if (!active) {
            spinAnim.to = 360 * (value % circleLength) / circleLength;

            if (__oldValue % circleLength >= value % circleLength)
                spinAnim.to += 360;

            spinAnim.restart();
        }

        __oldValue = value;
    }

    Component.onCompleted: __oldValue = value;

    Binding {
        restoreMode: Binding.RestoreBinding // 5.15's default, without its warning
        target: root; property: "__offset"; value: root.value / circleLength; when: !active
    }

    Binding {
        target: root; property: "rotation"; value: 360 * (__offset % 1.0); when: !spinAnim.running
        restoreMode: Binding.RestoreBinding // pre-5.15 behaviour, without 5.15's warning
    }

    PropertyAnimation {
        id: spinAnim; target: root; property: "rotation"; duration: 600; easing.type:Easing.OutBack
    }

    Image {
        id: pmBackground
        anchors.centerIn: parent
        smooth: true
        opacity: amBackground.opacity < 1.0 && activeBackground.opacity < 1.0
    }

    Image {
        id: amBackground
        anchors.centerIn: parent
        smooth: true
        opacity: 0
    }

    ColorizedImage {
        id: activeBackground
        anchors.centerIn: parent
        smooth: true
        opacity: 0
    }

    Text {
        id: handText
        anchors.horizontalCenter: parent.horizontalCenter
        y: 8
        rotation: -1 * root.rotation

        text: value

        horizontalAlignment:Text.AlignHCenter
        font.family: Theme.fontFamilyLight
        font.pixelSize: Theme.fontSizeMedium
    }

    states: [
        State {
            name: "active"; when: root.active
            PropertyChanges { target: activeBackground; opacity: 1 }
            PropertyChanges { target: handText; color: "white" }
        },
        State {
            name: "am"; when: amMode && !root.active
            PropertyChanges { target: amBackground; opacity: 1 }
            PropertyChanges { target: handText; color: "black" }
        },
        State {
            name: "pm"; when: !(amMode && root.active)
            PropertyChanges { target: handText; color: "white" }
        }
    ]

    transitions: [
        Transition {
            from: "active"
            PropertyAnimation { properties: "opacity"; duration: 500; easing.type: Easing.OutCubic }
            ColorAnimation { duration: 500 }
        },
        Transition {
            from: "am"; to: "pm"; reversible: true
            NumberAnimation { properties: "opacity"; duration: 500; easing.type: Easing.InOutQuad }
            ColorAnimation { duration: 500 }
        }
    ]
}
