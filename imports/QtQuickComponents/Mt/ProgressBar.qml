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
import Qt.labs.components 2.0 as Labs // RangeModel (was in Mt's C++ plugin)
import QtQuickComponents.Mt 1.0
import QtQuickComponents.Mt.Theme 1.0
import "Style"

/*!
    \qmlclass ProgressBar
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup buttons-and-controls
    \since QtQuickComponents.Mt 1.0

    \brief Shows the progress or continuation of a long-running operation.

    Some operations take a period of time to be performed and the user needs
    a confirmation that the operation is still ongoing. If the user does not get
    any confirmation, they might suspect that they did something wrong or that
    the device has broken. A progress bar is one of available mechanisms for
    providing this reassurance to the user.

    ProgressBar has the following presentation modes:

    \list

        \o \c determinate - the operation's duration is approximately known. The
        progress bar shows the proportion of the progress so far.

        \o \c indeterminate - the operation's duration is unknown. The progress
        bar is animated but no proportion of the progress is indicated.

    \endlist

    The user interface guidelines for a platform specify the occasions when a
    progress bar should be displayed and how to display it. However, a common
    rule of thumb is that if an operation takes less than 3 seconds, it is not
    necessary to show the progress bar.

    \section1 Using a Determinate Progress Bar

    A determinate progress bar has a minimum value, a maximum value and a
    current value. When you set the current value, the progress bar is drawn to
    indicate the proportion of that value between the minimum and maximum
    values.

    For example, if the minimum value is 0 and the maximum value is 100, setting
    \c value to 25 will result in the progress bar being filled one quarter along
    and it will look like the image below.

    \image TODO_screenshot_25_100_progress_bar.png

    The following code snippet creates a progress bar and demonstrates how a
    progress bar works. The timer is a repeating timer and, every time it is
    triggered, it increments the progress bar's \c value property. When the
    maximum value of the progress bar is reached, the "progress" is reset to the
    minimum value and it starts again.

    \qml
    ProgressBar {
        id: pbar
        minimumValue: 0
        maximumValue: 100
        value: 0

        Timer {
            id: timer
            interval: 100
            repeat: true
            running: true
            onTriggered: {
                pbar.value += 1.0;
                if (pbar.value >= pbar.maximumValue)
                    pbar.value = pbar.minimumValue;
            }
        }
    }
    \endqml

    \section1 Using an Indeterminate Progress Bar

    To show an indeterminate progress bar, set the \c indeterminate
    property to \c true. Setting the different value properties of an
    indeterminate progress bar has no effect. An indeterminate progress bar
    looks like the image below.

    \image TODO_screenshot_indeterminate_progress_bar.png

    The following code snippet binds the \c visible property of an indeterminate
    progress bar to the \c running property of the timer from the example above.

    \qml
    ProgressBar {
        indeterminate: true
        visible: timer.running
    }
    \endqml
*/

Item {
    id: container

    /*!
        \qmlproperty real QtQuickComponents.Mt1.0::ProgressBar::minimumValue

        The start value of a long-running operation. The progress bar's width is
        zero when the current value is set to \c minimumValue.

        The default value is \c 0.0
    */
    property alias minimumValue: progressModel.minimumValue

    /*!
        \qmlproperty real QtQuickComponents.Mt1.0::ProgressBar::maximumValue

        The end value of a long-running operation. The progress bar shows its
        full width when the current value is set to \c maximumValue.

        The default value is \c 1.0

    */
    property alias maximumValue: progressModel.maximumValue

    /*!
        The progress bar's current value. The progress bar's length is calculated as
        the proportion of \c value between \c minimumValue and \c maximumValue. For
        example, if the \c value is in the middle of \c minimumValue and \c
        maximumValue, the progress bar will be filled half way along.

        The default value is \c 0.0
    */
    property real value: progressModel.value

    /*!
        Indicates whether the operation's duration is known or not. The property can
        have the following values:

        \list

        \o \c true - the operation's duration is unknown, so the progress bar is
        animated. The  \c value, \c minimum, and \c maximum properties are ignored.

        \o \c false - the operation's duration is known, so the progress bar is
        drawn to indicate progress between the \c minimum and \c maximum values.

        \endlist

        The default value is \c false.
    */
    property bool indeterminate: false

    /*! \internal */
    property ProgressBarStyle style: ProgressBarStyle {}
    /*! \internal */
    property alias platformStyle: container.style // deprecated (use "style" property)

    implicitWidth: background.width
    implicitHeight: background.height

    BorderImage {
        id: background
        source: style.barBackground
        border {
            left: 8
            right: 8
        }
    }

    Rectangle {
        id: valueIndicator
        width: indeterminate ? fullWidth : (progressModel.position - progressModel.positionAtMinimum)
        height: 2
        color: enabled ? Theme.accentColor : "#999999"
        property int fullWidth: background.width - indicatorMargin * 2
        property int indicatorMargin: 2
        anchors.left: parent.left
        anchors.leftMargin: indicatorMargin
        anchors.verticalCenter: parent.verticalCenter
        clip: indeterminate

        BorderImage {
            id: pattern
            visible: indeterminate
            width: 2 * valueIndicator.fullWidth + sourceSize.width
            horizontalTileMode: BorderImage.Repeat
            source: style.indeterminateTexture
            NumberAnimation on x {
                running: indeterminate
                loops: Animation.Infinite
                from: - valueIndicator.fullWidth
                to: 0
                duration: 8000
            }
        }
    }

    Labs.RangeModel {
        id: progressModel
        positionAtMinimum: valueIndicator.indicatorMargin
        positionAtMaximum: background.width - valueIndicator.indicatorMargin

        // Defaults from Common API specification
        minimumValue: 0
        maximumValue: 1.0
    }

    Binding {
        property: "value"
        target: progressModel
        value: container.value
    }
}
