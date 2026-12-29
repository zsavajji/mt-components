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
import QtQml 2.15 // Binding.restoreMode

/*!
    \qmlclass SliderTemplate
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \since 1.0

    Base function for Slider-like components. 
*/
Item {
    id: slider

    //
    // Common API
    //

    /*!
        Orientation of the component: can be Qt.Vertical or Qt.Horizontal (default).
    */
    property int orientation: Qt.Horizontal

    /*!
        Current value of the slider. Default = 0.0. This property is always updated when \l pressed is \c false.
        Can be also updated live during the sliding.
    */
    property real value: range.value

    /*!
        \qmlproperty real QtQuickComponents.Mt1.0::SliderTemplate::minimumValue

        Minimum value that can be chosen with the slider. Default = 0.0.
    */
    property alias minimumValue: range.minimumValue

    /*!
        \qmlproperty real QtQuickComponents.Mt1.0::SliderTemplate::maximumValue

        Maximum value that can be chosen with the slider. Default = 100.0.
    */
    property alias maximumValue: range.maximumValue

    /*!
        \qmlproperty bool QtQuickComponents.Mt1.0::SliderTemplate::pressed

        This property is true during the sliding. It gets activated in the whole slider area.
    */
    property alias pressed: mouseArea.pressed

    /*!
        \qmlproperty real QtQuickComponents.Mt1.0::SliderTemplate::stepSize

        Distance between two selectable values. Default is 1.0.
    */
    property alias stepSize: range.stepSize

    //
    // Public extensions
    //

    /*!
        \qmlproperty bool QtQuickComponents.Mt1.0::SliderTemplate::inverted

        If true the minimum position will start from the right (horizontal), bottom (vertical)
    */
    property alias inverted: range.inverted


    // Value indicator displays the current value near the slider
    // if valueIndicatorText == "", a default formating will be applied
    /*!
        Text that is displayed by the value indicator.
    */
    property string valueIndicatorText: formatValue(range.value)

    /*!
        Property default is \c false

        Toggle the visibility of the value indicator.
    */
    property bool valueIndicatorVisible: false

    /*!
        Property default is \c 1

        Distance of the value indicator from the slider.
    */
    property int valueIndicatorMargin: 1

    /*!
        Position of the value indicator.
        Possible values:
        \list
        \o In horizontal - "Left" or "Right" (default "Left")
        \o In vertical - "Top" or "Bottom" (default "Top")
        \endlist
    */
    property string valueIndicatorPosition: __isVertical ? "Left" : "Top"

    // The default implementation for label hides decimals until it hits a
    // floating point value at which point it keeps decimals

    /*!
        \internal
    */
    property bool __useDecimals: false

    /*!
        This function is used by the value indicator to show the current value.
        Reimplement this function if you want to show different information.

        By default the value \a v is rounded to the nearest int value.
    */
    function formatValue(v) {
        return __useDecimals ? (v.toFixed(2)) : v;
    }

    //
    // "Protected" properties
    //

    // Hooks for customizing the pieces of the slider
    /*!
        \internal
    */
    property Item __grooveItem
    /*!
        \internal
    */
    property Item __valueTrackItem
    /*!
        \internal
    */
    property Item __handleItem
    /*!
        \internal
    */
    property Item __valueIndicatorItem
    /*!
        \internal
    */
    property bool __isVertical: orientation == Qt.Vertical

    implicitWidth: 298
    implicitHeight: handle.height

    width: __isVertical ? implicitHeight : implicitWidth
    height: __isVertical ? implicitWidth : implicitHeight

    // This is a template slider, so every piece can be modified by passing a
    // different Component. The main elements in the implementation are
    //
    // - the 'range' does the calculations to map position to/from value,
    //   it also serves as a data storage for both properties;
    //
    // - the 'fakeHandle' is what the mouse area drags on the screen, it feeds
    //   the 'range' position and also reads it when convenient;
    //
    // - the real 'handle' it is the visual representation of the handle, that
    //   just follows the 'fakeHandle' position.
    //
    // Everything is encapsulated in a contents Item, so for the
    // vertical slider, we just swap the height/width, make it
    // horizontal, and then use rotation to make it vertical again.

    Component.onCompleted: {
        __grooveItem.parent = groove;
        __valueTrackItem.parent = valueTrack;
        __handleItem.parent = handle;
        __valueIndicatorItem.parent = valueIndicator;
    }

    Labs.RangeModel {
        id: range
        minimumValue: 0.0
        maximumValue: 1.0
        value: 0
        stepSize: 0.0
        onValueChanged: {
            // XXX: Moved that outside formatValue to get rid of binding loop warnings
            var v = range.value
            if (parseInt(v) != v)
                __useDecimals = true;
        }
        positionAtMinimum: 0
        positionAtMaximum: contents.width - handle.width
        onMaximumValueChanged: __useDecimals = false;
        onMinimumValueChanged: __useDecimals = false;
        onStepSizeChanged: __useDecimals = false;
    }

    // We need Binding elements that will not be broken
    // when we assign to the "value" property
    Binding {
        restoreMode: Binding.RestoreBinding // 5.15's default, without its warning
        property: "value"
        target: range
        value: slider.value
        when: !mouseArea.pressed
    }

    Binding {
        restoreMode: Binding.RestoreBinding // 5.15's default, without its warning
        property: "value"
        target: slider
        value: range.value
        when: mouseArea.pressed
    }

    Item {
        id: contents

        width: __isVertical ? slider.height : slider.width
        height: __isVertical ? slider.width : slider.height
        rotation: __isVertical ? -90 : 0

        anchors.centerIn: slider

        Item {
            id: groove
            anchors.fill: parent
        }

        Item {
            id: valueTrack

            anchors.top: parent.top
            anchors.bottom: parent.bottom
            anchors.left: groove.left
            anchors.right: handle.horizontalCenter

            states: State {
                when: slider.inverted
                PropertyChanges {
                    target: valueTrack
                    anchors.rightMargin: 0
                    anchors.leftMargin: - handle.width / 2
                }
                AnchorChanges {
                    target: valueTrack
                    anchors.left: handle.horizontalCenter
                    anchors.right: groove.right
                }
            }
        }

        Item {
            id: handle
            rotation: __isVertical ? 90 : 0

            anchors.verticalCenter: parent.verticalCenter
            width: __handleItem.width
            height: __handleItem.height

            x: fakeHandle.x
            Behavior on x {
                id: behavior
                enabled: !mouseArea.drag.active

                PropertyAnimation {
                    duration: behavior.enabled ? 150 : 0
                    easing.type: Easing.OutSine
                }
            }
        }

        Item {
            id: fakeHandle
            width: handle.width
            height: handle.height
        }

        MouseArea {
            id: mouseArea
            anchors.fill: parent

            drag.target: fakeHandle
            drag.axis: Drag.XAxis
            drag.minimumX: range.positionAtMinimum
            drag.maximumX: range.positionAtMaximum

            onPressed: {
                // Clamp the value
                var newX = Math.max(mouse.x, drag.minimumX);
                newX = Math.min(newX, drag.maximumX) - handle.width / 2;

                // Debounce the press: a press event inside the handler will not
                // change its position, the user needs to drag it.
                if (Math.abs(newX - fakeHandle.x) > handle.width / 2)
                    range.position = newX;
            }

//            DebugRect{objectName: "slider_MouseArea"} // can't incluse ".." for DebugRect

        }

        Item {
            id: valueIndicator

            rotation: __isVertical ? 90 : 0
            visible: valueIndicatorVisible

            width: __valueIndicatorItem.width //+ (__isVertical? (handle.width/2) : 0 )
            height: __valueIndicatorItem.height

            state: {
                if (!__isVertical)
                    return slider.valueIndicatorPosition;

                if (valueIndicatorPosition == "Right")
                    return "Bottom";
                if (valueIndicatorPosition == "Top")
                    return "Right";
                if (valueIndicatorPosition == "Bottom")
                    return "Left";

                return "Top";
            }

            anchors.margins: valueIndicatorMargin

            states: [
                State {
                    name: "Top"
                    AnchorChanges {
                        target: valueIndicator
                        anchors.bottom: handle.top
                        anchors.horizontalCenter: handle.horizontalCenter
                    }
                },
                State {
                    name: "Bottom"
                    AnchorChanges {
                        target: valueIndicator
                        anchors.top: handle.bottom
                        anchors.horizontalCenter: handle.horizontalCenter
                    }
                },
                State {
                    name: "Right"
                    AnchorChanges {
                        target: valueIndicator
                        anchors.left: handle.right
                        anchors.verticalCenter: handle.verticalCenter
                    }
                },
                State {
                    name: "Left"
                    AnchorChanges {
                        target: valueIndicator
                        anchors.right: handle.left
                        anchors.verticalCenter: handle.verticalCenter
                    }
                }
            ]
        }
    }

    // when there is no mouse interaction, the handle's position binds to the value
    Binding {
        restoreMode: Binding.RestoreBinding // 5.15's default, without its warning
        when: !mouseArea.drag.active
        target: fakeHandle
        property: "x"
        value: range.position
    }

    // when the slider is dragged, the value binds to the handle's position
    Binding {
        restoreMode: Binding.RestoreBinding // 5.15's default, without its warning
        when: mouseArea.drag.active
        target: range
        property: "position"
        value: fakeHandle.x
    }
}
