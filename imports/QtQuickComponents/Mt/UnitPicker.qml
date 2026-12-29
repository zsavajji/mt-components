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
import QtQuickComponents.Mt.Theme 1.0
import "private/UnitPicker.js" as Private
import "Style"          // UnitPickerStyle

/*!
    \qmlclass QtQuickComponents.Mt::UnitPickerPage
    \inherits Item
    \ingroup pickers
    \inqmlmodule QtQuickComponents.Mt 1.0

    The UnitPicker is a component that allows the user to select three digit value
    of given units.

    \qml
    UnitPicker {
        units: ["B", "kB", "MB", "GB"]
    }
    \endqml
 */
Item {
    id: unitPicker

    /*!
        Current \c value of the unit picker. Value range is limited by \c minimumValue and
        \c maximumValue. Default = 0. If given \c value is out of bounds then the value is clamped to the
        value range.

        \sa minimumValue, maximumValue
    */
    property int value

    /*!
        Current \c unit of the unit picker. Default is the first unit defined in units.

        \sa units
    */
    property variant unit

    /*!
        JavaScript array providing units for the unit picker.
    */
    property variant units

    /*!
        Minimum value of the unit.

        Allowed minimum value range is between 0 - 999. Default = 0.
        If given \c minimumValue is out of bounds then the minimum value is clamped to the
        minimum value range. When \c minimumValue is set, \c value cannot be less than minimum value.

        // Document onUnitChanged and dynamically updating minimumValue

        \sa unit value
    */
    property int minimumValue

    /*!
        Maximum value value of the unit.

        Allowed maximum value range is between 0 - 999. Default = 999.
        If given \c maximumValue is out of bounds then the \c maximumValue is clamped to the
        maximum value range. When \c maximumValue is set, \c value cannot be more than maximum value.

        // Document onUnitChanged and dynamically updating maximumValue.

        \sa unit
     */
    property int maximumValue: 999

    /********************** PRIVATE *************************/

    /*!
        \internal
        Property for styling the component.
    */
    property UnitPickerStyle style: UnitPickerStyle {}

    /*! \internal */
    implicitHeight: style.implicitHeight

    /*! \internal */
    implicitWidth: style.implicitWidth

    /*! \internal */
    onValueChanged: {
        value = Private.clamp(value, minimumValue, maximumValue)
        var digits = Private.splitDigits(value)
        var minDigits = Private.splitDigits(minimumValue)
        var maxDigits = Private.splitDigits(maximumValue)
        var updated = false;

        var digitIndex = Private.valueIndex(thirdDigitModel, digits[0])
        if (!thirdDigit.moving && digitIndex !== thirdDigit.currentIndex)
            thirdDigit.currentIndex = digitIndex

        // Third digit value higher than minimum value's third digit.
        // => Update lower boundry of second digit
        // When value of 3rd digit is more than it's max, then min of 2nd digit is 0.
        // When value of 3rd digit is less than it's min, then max of 2nd digit is 9.
        updated = Private.updateModel(secondDigitModel,
                                      digits[0] > minDigits[0] ? 0 : minDigits[1],
                                                                 digits[0] < maxDigits[0] ? 9 : maxDigits[1])
        if (updated) {
            digitIndex = Private.valueIndex(secondDigitModel, digits[1])
            if (!secondDigit.moving && digitIndex !== secondDigit.currentIndex)
                secondDigit.currentIndex = digitIndex
        }

        digitIndex = Private.valueIndex(secondDigitModel, digits[1])
        if (!secondDigit.moving && digitIndex !== secondDigit.currentIndex)
            secondDigit.currentIndex = digitIndex

        // Value's second digit higher than minimumValue's second digit or
        // Value's third digit higher than minimumValue's third digit.
        // => Update lower boundry of first digit
        // When value of 3rd or 2nd digit is more than it's max, then min of 1st digit is 0.
        // When value of 3rd or 2nd digit is less than it's min, then max of 1st digit is 9.
        updated = Private.updateModel(firstDigitModel,
                                      (digits[1] > minDigits[1] || digits[0] > minDigits[0]) ? 0 : minDigits[2],
                                                                                               (digits[1] < maxDigits[1] || digits[0] < maxDigits[0]) ? 9 : maxDigits[2])
        if (updated) {
            digitIndex = Private.valueIndex(firstDigitModel, digits[2])
            if (!firstDigit.moving && digitIndex !== firstDigit.currentIndex)
                firstDigit.currentIndex = digitIndex
        }

        // Should we mask calls to Private.valueIndex ?
        digitIndex = Private.valueIndex(firstDigitModel, digits[2])
        if (!firstDigit.moving && digitIndex !== firstDigit.currentIndex)
            firstDigit.currentIndex = digitIndex
    }

    /*! \internal */
    onMinimumValueChanged: {
        minimumValue = Private.clamp(minimumValue, 0, maximumValue)
        Private.updateModels(value, minimumValue, maximumValue);
    }

    /*! \internal */
    onMaximumValueChanged: {
        maximumValue = Private.clamp(maximumValue, minimumValue, 999)
        Private.updateModels(value, minimumValue, maximumValue);
    }

    /*! \internal */
    onUnitsChanged: {
        unitModel.clear()
        for (var i = 0; i < units.length; ++i)
            unitModel.append({"text" : "" + units[i]})

        if (unit === undefined && unitModel.count > 0)
            unit = unitModel.get(0).text
    }

    /*! \internal */
    onUnitChanged: {
        if (!unitsTumbler.pressed && !unitsTumbler.moving) {
            // Handle only changes via API
            for (var i = 0; i < unitModel.count; ++i) {
                if (unitModel.get(i).text === unit) {
                    unitsTumbler.currentIndex = i
                    Private.saveUnit(unit)
                    return;
                }
            }
            // Invalid unit set via API
            unitPicker.unit = Private.restoreUnit();
        }
    }

    Rectangle {
        id: topLine

        anchors.top: parent.top
        color: Theme.accentColor
        height: 1
        width: parent.width
    }

    // Top Gradient
    Rectangle {
        anchors.top: topLine.bottom
        height: style.shadowWidth
        z: 1
        width: parent.width
        opacity: 0.3
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#dedede" }
            GradientStop { position: 1.0; color: "transparent" }
        }
    }

    Row {
        spacing: Theme.paddingSmall

        anchors.top: topLine.bottom
        anchors.bottom: bottomLine.top
        width: childrenRect.width

        Tumbler {
            id: thirdDigit
            width: style.tumblerWidth
            height: parent.height
            loop: true
            model: ListModel {
                id: thirdDigitModel
                Component.onCompleted: {
                    for (var i = 0; i < 10; i++) {
                        thirdDigitModel.append({"text": "" + i})
                    }
                }
            }

            onCurrentIndexChanged: {
                // Change only when user interacts with UnitPicker
                if (moving) {
                    unitPicker.value = Private.unitPickerValue(thirdDigitModel, thirdDigit.currentIndex, secondDigitModel, secondDigit.currentIndex,
                                                               firstDigitModel, firstDigit.currentIndex)
                }
            }
        }

        Tumbler {
            id: secondDigit
            width: style.tumblerWidth
            height: parent.height
            loop: true
            model: ListModel {
                id: secondDigitModel
                Component.onCompleted: {
                    for (var i = 0; i < 10; i++) {
                        secondDigitModel.append({"text": "" + i})
                    }
                }
            }

            onCurrentIndexChanged: {
                // Change only when user interacts with UnitPicker
                if (moving) {
                    unitPicker.value = Private.unitPickerValue(thirdDigitModel, thirdDigit.currentIndex, secondDigitModel, secondDigit.currentIndex,
                                                               firstDigitModel, firstDigit.currentIndex)
                }
            }
        }

        Tumbler {
            id: firstDigit
            width: style.tumblerWidth
            height: parent.height
            loop: true
            model: ListModel {
                id: firstDigitModel
                Component.onCompleted: {
                    for (var i = 0; i < 10; i++) {
                        firstDigitModel.append({"text": "" + i})
                    }
                }
            }

            onCurrentIndexChanged: {
                // Change only when user interacts with UnitPicker
                if (moving) {
                    unitPicker.value = Private.unitPickerValue(thirdDigitModel, thirdDigit.currentIndex, secondDigitModel, secondDigit.currentIndex,
                                                               firstDigitModel, firstDigit.currentIndex)
                }
            }
        }

        Tumbler {
            id: unitsTumbler
            width: style.tumblerWidth
            height: parent.height
            loop: true
            fontBold: false
            model: ListModel {
                id: unitModel
            }

            onCurrentIndexChanged: {
                // Change only when user interacts with UnitPicker
                if (moving) {
                    // Bounds checking
                    unitPicker.unit = unitModel.get(currentIndex).text
                    Private.saveUnit(unitPicker.unit)
               }
            }
        }
    }

    // Bottom Gradient
    Rectangle {
        anchors.bottom: bottomLine.top
        height: style.shadowWidth
        width: parent.width
        opacity: 0.3
        gradient: Gradient {
            GradientStop { position: 0.0; color: "transparent" }
            GradientStop { position: 1.0; color: "#dedede" }
        }
    }

    Rectangle {
        id: bottomLine

        anchors.bottom: parent.bottom
        color: Theme.accentColor
        height: 1
        width: parent.width
    }
}
