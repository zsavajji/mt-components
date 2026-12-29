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
    id: root

    title: qsTr("Change UnitPicker Settings")
    toolBar: commonTools

    property int value: 0
    property string unit
    property int minimumValue: 0
    property int maximumValue: 999

    ListView {
        id: unitPickerSettings
        anchors.fill: parent
        model: unitPickerSettingsModel
    }

    VisualItemModel {
        id: unitPickerSettingsModel

        ListActionItem {
            width: unitPickerSettings.width
            title: qsTr("Set value 651")
            actionItem: CheckBox {
                onCheckedChanged: {
                    if (checked)
                        root.value = 651
                }
            }
        }

        ListActionItem {
            width: unitPickerSettings.width
            title: qsTr("Set unit MB")
            actionItem: CheckBox {
                onCheckedChanged: {
                    if (checked)
                        root.unit = "MB"
                }
            }
        }

        ListActionItem {
            width: unitPickerSettings.width
            title: qsTr("Set minimum 107")
            actionItem: Switch {
                onCheckedChanged: {
                    if (checked)
                        root.minimumValue = 107
                    else
                        root.minimumValue = 0
                }
            }
        }
        ListActionItem {
            width: unitPickerSettings.width
            title: qsTr("Set maximum 751")
            actionItem: Switch {
                onCheckedChanged: {
                    if (checked)
                        root.maximumValue = 751
                    else
                        root.maximumValue = 999
                }
            }
        }
    }
}
