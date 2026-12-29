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

Page {
    id: scrollPage
    toolBar: commonTools

    Flickable {
        id: flick
        anchors.fill: parent
        anchors.margins: -parent.anchors.margins
        contentWidth: scrollableRect.width
        contentHeight: scrollableRect.height
        clip: true

        Item {
            id: scrollableRect
            width: widthSlider.value
            height: heightSlider.value
            Rectangle {
                width: parent.width
                height: parent.height
                color: Qt.lighter(Theme.accentColor)

                Rectangle {width: 10; height: 10; color: Qt.darker(Theme.accentColor); anchors{ top: parent.top; left: parent.left } }
                Rectangle {width: 10; height: 10; color: Qt.darker(Theme.accentColor); anchors{ top: parent.top; right: parent.right } }
                Rectangle {width: 10; height: 10; color: Qt.darker(Theme.accentColor); anchors{ bottom: parent.bottom; left: parent.left } }
                Rectangle {width: 10; height: 10; color: Qt.darker(Theme.accentColor); anchors{ bottom: parent.bottom; right: parent.right } }
            }
        }
    }

    Column {
        anchors.fill: parent

        spacing: 10

        ListActionItem {

            width: parent.width
            title: qsTr("Always show ScrollDecorator")
            showPressed: false
            onClicked: alwaysShowDecorator.checked = !alwaysShowDecorator.checked
            actionItem: CheckBox {
                id: alwaysShowDecorator
                checked: false
            }
        }

        Label {
            text: qsTr("Modify the sliders to adjust the size of the scrollable area")
            width: parent.width
        }

        Label {
            text: qsTr("height:")
        }
        Slider {
            width: parent.width
            id: heightSlider
            onValueChanged: scrollableRect.height=value
            minimumValue: 100
            maximumValue: 1000
            value: 480
        }
        Label {
            text: qsTr("width:")
        }
        Slider {
            width: parent.width
            id: widthSlider
            onValueChanged: scrollableRect.width=value
            minimumValue: 100
            maximumValue: 1000
            value: 340
        }
    }

    ScrollDecorator {
        id: scrollDecorator
        flickableItem: flick
        __alwaysShowIndicator: alwaysShowDecorator.checked
    }
}
