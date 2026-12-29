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
import QtQuickComponents.Mt.Theme 1.0
import "private/ImageProvider.js" as ImageProvider

/*!
    \qmlclass ColorPicker
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \since QtQuickComponents.Mt 1.0

    \brief The color picker component.

    \section1 Showing a Color Picker

    The code snippet below illustrates how to create a ColorPicker.

    \sa TimePicker, DatePicker

    \qml
        ColorPicker {
            id: colorPicker
        }
    \endqml
*/

Item {
    id: colorPicker

    /*!
        \qmlproperty color QtQuickComponents.Mt1.0::ColorPicker::color

        This property holds the color. The default value is \c "#1C94FF".
    */
    property color color: __colors[__index]

    /*! \internal */
    property int __inRadius: 73
    /*! \internal */
    property int __outRadius: 111
    /*! \internal */
    property bool __active: false

    /*! \internal */
    property real __angle: 0 // [-Pi * 1/12, Pi * 23/12]
    /*! \internal */
    property int __index: 0

    /*! \internal */
    property variant __colors: ['#1C94FF', '#39B54A', '#8CC63F', '#D9E021', '#FBB03B', '#F7931E', '#F15A24', '#D4142F', '#D4145A', '#93278F', '#662D91', '#0071BC']
    /*! \internal */
    property real __2Pi: 2 * Math.PI

    /*! \internal */
    property Style __style: Style {}

    implicitWidth: 320
    implicitHeight: 318

    PropertyAnimation {
        id: spinAnim; target: colorPicker; property: "__angle"; duration: 600; easing.type:Easing.OutBack
    }

    Image {
        id: arrow

        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: circle.top
        anchors.bottomMargin: 12
        source: ImageProvider.toImageUrl("qgm_colourpicker_arrow_" + __style.themeString)
        smooth: true
    }

    Image {
        id: circle

        anchors.centerIn: parent
        source: ImageProvider.toImageUrl("qgm_colourpicker_background_" + __style.themeString)
        smooth: true
        rotation: 360 * __angle / __2Pi
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent

        property real previousAngle: 0


        onPressed: {
            spinAnim.stop();
            var deltaX = width / 2 - mouseX;
            var deltaY = mouseY - height / 2;
            var dist = Math.sqrt(deltaX * deltaX + deltaY * deltaY);

            if (__inRadius < dist && dist < __outRadius)
                __active = true;

            previousAngle = Math.atan2(deltaX, deltaY);
        }

        onReleased: {
            __active = false;
            spinAnim.to = __index * __2Pi / 12;
            spinAnim.start();
        }

        onPositionChanged: {
            if (__active) {
                var deltaX = width / 2 - mouseX;
                var deltaY = mouseY - height / 2;
                var newAngle = Math.atan2(deltaX, deltaY);

                var deltaAngle = newAngle - previousAngle;
                previousAngle = newAngle;

                if (deltaAngle > Math.PI)
                    deltaAngle -= 2 * Math.PI;
                else if (deltaAngle < -Math.PI)
                    deltaAngle += 2 * Math.PI;

                if (__angle + deltaAngle < -__2Pi / 24)
                    __angle += deltaAngle + __2Pi;
                else if (__angle + deltaAngle > __2Pi - __2Pi / 24)
                    __angle += deltaAngle - __2Pi;
                else
                    __angle += deltaAngle;

                if (Math.abs(__index - 12 * __angle / __2Pi) > 0.51) {
                    __index = Math.round(12 * __angle / __2Pi) % 12;
                }
            }
        }
    }
}
