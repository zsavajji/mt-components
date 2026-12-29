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

Page {
    title: "Custom UnitPicker Page"
    toolBar: commonTools

    UnitPicker {
        id: unitPicker
        anchors.centerIn: parent
        units: ["B", "kB", "MB", "GB"]
    }

    Button {
        id: button
        anchors.top: unitPicker.bottom
        anchors.topMargin: 15
        text: "Change Unit Picker API values"
        onClicked: pageStack.push(settings)
    }

    Label {
        anchors.top: button.bottom
        anchors.topMargin: 15
        text: "Current value: " + unitPicker.value + " " + unitPicker.unit
    }

    UnitPickerSettings {
        id: settings

        onValueChanged: unitPicker.value = value
        onUnitChanged: unitPicker.unit = unit
        onMinimumValueChanged: unitPicker.minimumValue = minimumValue
        onMaximumValueChanged: unitPicker.maximumValue = maximumValue
    }
}
