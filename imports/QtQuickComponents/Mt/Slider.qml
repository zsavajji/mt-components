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
import "private"            // SliderTemplate

/*!
    \qmlclass Slider
    \inherits SliderTemplate
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup buttons-and-controls
    \since QtQuickComponents.Mt 1.0

    \brief Lets the user select a value within a fixed range by sliding the
    handle.

    The range is set by the slider's \c minimumValue and \c maximumValue. The
    value is incremented using the \c stepSize property. If the \c minimumValue
    is \c 0, the \c maximumValue is \c 100, and the \c stepSize value is \c 40,
    the possible Slider values are \c 0, \c 40, \c 80, and \c 100. All the
    numeric values of the slider are floating point values.

    When the user slides the handle, the \c value is updated and the \c
    valueChanged signal is emitted. If the \c valueIndicatorVisible property is
    \c true, the value indicator is shown beside the handle when the user
    presses the handle. The value indicator shows the text of \c
    valueIndicatorText, but if \c valueIndicatorText contains an empty string,
    the indicator shows the current \c value instead.

    \section1 Setting Up a Slider

    In the code snippet below the slider's maximum, minimum, and current values
    are set as well as the step size. The \c valueIndicatorVisible property is
    set to true.

    // Code example goes here.

    In the the screenshot below the slider's \c value is shown on the value indicator.

    // Image of slider goes here.

    A vertical slider is configured by setting the property \c orientation to
    \c Qt.Vertical. This slider also has a visible value indicator and the
    \c inverted property is set to true, so the minimum value is at the bottom of
    the slider. The value of the \c valueIndicatorText property is \c Volume.

    // Insert code sample here.

    When the user drags the slider's handle, the value indicator shows the text
    \c Volume.

    // Image here.

    \sa SliderTemplate

*/
SliderTemplate {
    id: slider

    /*! \internal */
    property SliderStyle style: SliderStyle {}
    /*! \internal */
    property alias platformStyle: slider.style // deprecated (use "style" property)

    implicitHeight: Theme.minTouchHeight

    __handleItem: ColorizedImage {
        source: enabled ? (pressed ? style.handleBackgroundPressed : style.handleBackground) : style.handleBackgroundDisabled
    }

    __grooveItem: BorderImage {
            source: style.grooveItemBackground
            border { left: 4; right: 4 }
            height: 6
            anchors.centerIn: parent
            width: parent.width
    }

    __valueTrackItem: Rectangle {
        color: enabled ? Theme.accentColor : "#999999"
        height: 2
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: 2
    }

    __valueIndicatorItem: ColorizedImage {
        id: indicatorBackground
        width: Math.max(30, label.width + 12)
        y: -4
        source: style.valueBackground
        leftBorder: 8
        topBorder: 8
        rightBorder: 8
        bottomBorder: 8

        Behavior on opacity {
            NumberAnimation {
                duration: 200
                easing.type: Easing.OutCubic
            }
        }

        ColorizedImage {
            id: arrow
            source: style.labelArrowDown
            anchors.top: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text {
            id: label
            anchors.baseline: parent.bottom
            anchors.baselineOffset: -6
            anchors.horizontalCenter: parent.horizontalCenter
            text: slider.valueIndicatorText
            color: slider.style.textColor
            font.pixelSize: slider.style.fontPixelSize
            font.family: slider.style.fontFamily
        }

        opacity: slider.valueIndicatorVisible && slider.pressed && slider.orientation == Qt.Horizontal ? 1 : 0
    }
}
