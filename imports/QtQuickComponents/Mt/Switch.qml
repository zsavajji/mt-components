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
import "Style"
import "private"

/*!
    \qmlclass Switch
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup buttons-and-controls
    \since 1.0
    \inherits Item

    \brief Provides an icon representing a physical switch that the user can
    turn on and off.

    The Switch component is similar to the CheckBox component but instead of
    selecting items it should be used when setting options to On/Off.

    You can bind the Switch component to a feature that the application has to
    enable or disable depending on the user's input, for example. Switch has
    similar usage and API as \l CheckBox, except that Switch does not provide a
    built-in label.

    \section1 Using a Switch

    In this example the user can turn a switch on and off. In the code snippet
    below the switch is defined. The text label is bound to the \c checked
    property - this way the text label shows the switch's state to the user.

    // Code snippet

    The screenshot below illustrates the case where the user has turned the
    switch on.

    // image of switch
*/

Item {
    id: root

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::Switch::text

        Text to display in the Label to the right of the switch.
        The default is "", i.e., no text shown.

        \deprecated since 1.0.
    */
    property alias text: label.text

    DeprecationWarning {
        target: root
        propertyName: "text"
        value: ""
        message: "Switch.text is deprecated. Use ListActionItem instead."
    }

    /*!
        If a switch is turned on, \c checked is \c true; otherwise \c false.
        The property is set to \c false by default.

        \sa clicked
    */
    property bool checked: false

    /*!
        Signal Test for detecting button clicks. If the button is pressed, released, then
        this signal will be emitted.

        The signal handler, \c onClicked(), can bind to state changes or other actions.
    */
    signal clicked


    /********************** PRIVATE *************************/
    /*! \internal */
    property SwitchStyle style: SwitchStyle {}
    /*! \internal */
    property alias platformStyle: root.style // deprecated (use "style" property)

    implicitWidth: text !== "" ? 320-2*Theme.pageMargin : slider.width // TODO: Get actual screen width when available
    implicitHeight: Math.max(slider.height, label.height)

    Label {
        id: label
        anchors.left: parent.left
        anchors.right: slider.left
        anchors.rightMargin: 15
        anchors.verticalCenter: parent.verticalCenter
        elide: root.style.elideMode
    }

    Item {
        id: slider

        width: 54
        height: 28
        anchors.right: parent.right

        state: root.checked ? "checked" : "unchecked"
        states: [
            State {
                name: "unchecked"
                PropertyChanges { target: knob; x: style.minKnobX }
            },
            State {
                name: "checked"
                PropertyChanges { target: knob; x: style.maxKnobX }
            }
        ]

        transitions: [
            Transition {
                SmoothedAnimation { properties: "x"; velocity: 500; maximumEasingTime: 0 }
            }
        ]

        ColorizedImage {
            id: gutter
            source: slider.enabled ? (checked ? (mouse.pressed ? style.switchOnPressed : style.switchOn)
                                              : (mouse.pressed ? style.switchOffPressed : style.switchOff))
                                   : (checked ? style.switchOnDisabled : style.switchOffDisabled)
        }

        property real knobPos: (knob.x - style.minKnobX) / (style.maxKnobX - style.minKnobX)
        ColorizedImage {
            id: knob
            anchors.verticalCenter: gutter.verticalCenter
            source: (slider.enabled ? (mouse.pressed ?
                                           (checked ? style.thumbOnPressed : style.thumbOffPressed) :
                                           (checked ? style.thumbOn : style.thumbOff))
                                    : style.thumbDisabled)
        }

        MouseArea {
            id: mouse
            anchors.fill: parent
            property int downMouseX
            property int downKnobX

            function snap() {
                if (knob.x < (style.maxKnobX + style.minKnobX) / 2) {
                    if (root.checked) {
                        root.checked = false;
                        root.clicked();
                    } else {
                        knob.x = style.minKnobX;
                    }
                } else {
                    if (!root.checked) {
                        root.checked = true;
                        root.clicked();
                    } else {
                        knob.x = style.maxKnobX;
                    }
                }
            }

            onPressed: {
                downMouseX = mouseX;
                downKnobX = knob.x;
            }

            onPositionChanged: {
                var newKnobX = downKnobX - (downMouseX - mouseX);
                knob.x = newKnobX < style.minKnobX ? style.minKnobX : newKnobX > style.maxKnobX ? style.maxKnobX : newKnobX;
            }

            onReleased: {
                if (Math.abs(downMouseX - mouseX) < 5) {
                    root.checked = !root.checked;
                    root.clicked();
                } else {
                    snap();
                }
            }

            onCanceled: snap()

            DebugRect { objectName: "switch_MouseArea" }
        }
    }
}
