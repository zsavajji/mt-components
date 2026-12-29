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
import "Style"   // UnitPickerStyle
import "private" // PickerPage

/*!
    \qmlclass QtQuickComponents.Mt::UnitPickerPage
    \inherits Page
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup pickers

    The UnitPickerPage is a l{Page} that allows the user to select three digit value
    of given units.

    \qml
    ApplicationWindow {
        initialPage: unitPickerPage

        UnitPickerPage {
            id: unitPickerPage
            titleText: "Choose a file size"

            acceptButtonText: "Ok"
            rejectButtonText: "Cancel"
            units: ["B", "kB", "MB", "GB"]
        }
    }
    \endqml
 */
PickerPage {
    id: unitPickerPage

    /*!
        Current \c value of the unit picker. Value range is limited by \c minimumValue and
        \c maximumValue. Default = 0. If given \c value is out of bounds then the value is clamped to the
        value range.

        \sa minimumValue, maximumValue
    */
    property int value

    /*! \qmlproperty int QtQuickComponents.Mt1.0::UnitPickerPage::unit

        Current \c unit of the unit picker. Default is the first unit defined in units.
    */
    property alias unit: unitPicker.unit

    /*! \qmlproperty variant QtQuickComponents.Mt1.0::UnitPickerPage::units

        JavaScript array providing units for the unit picker.
    */
    property alias units: unitPicker.units

    /*! \qmlproperty int QtQuickComponents.Mt1.0::UnitPickerPage::minimumValue

        Minimum value of the unit.

        Allowed minimum value range is between 0 - 999. Default = 0.
        If given \c minimumValue is out of bounds then the minimum value is clamped to the
        minimum value range. When \c minimumValue is set, \c value cannot be less than minimum value.

        // Document onUnitChanged and dynamically updating minimumValue

        \sa unit value
    */
    property alias minimumValue: unitPicker.minimumValue

    /*! \qmlproperty int QtQuickComponents.Mt1.0::UnitPickerPage::maximumValue

        Maximum value value of the unit.

        Allowed maximum value range is between 0 - 999. Default = 999.
        If given \c maximumValue is out of bounds then the \c maximumValue is clamped to the
        maximum value range. When \c maximumValue is set, \c value cannot be more than maximum value.

        // Document onUnitChanged and dynamically updating maximumValue.

        \sa unit
     */
    property alias maximumValue: unitPicker.maximumValue

    /********************** PRIVATE *************************/

    /*! \internal */
    style: UnitPickerPageStyle {}

    /*! \internal */
    __separatorVisible: false

    /*! \internal */
    content: UnitPicker {
        id: unitPicker
    }

    /*! \internal */
    onAccepted: value = unitPicker.value

    /*! \internal */
    onStatusChanged: {
        if (status == PageStatus.Activating) {
            unitPicker.value = value
        }
    }

    // TODO : Change PickerPage to have proper header. So that Title and additional info can be
    // easily layoutted at same level.
    Text {
        id: valueText

        anchors {
            right: parent.right
            baseline: parent.top
            baselineOffset:  unitPickerPage.style.headerTopMargin + unitPickerPage.style.titleBaselineOffset
        }

        font { family: Theme.fontFamilyLight; pixelSize: Theme.fontSizeExtraLarge }
        color: Theme.foregroundColor // N9 port: unset (black), invisible in Dark
        text: {
            return unitPicker.value + " " + unitPicker.unit
        }
    }
}
