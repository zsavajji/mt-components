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
    id: themePage

    title: qsTr("Theme")

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    toolBar: commonTools

    Flickable {
        id: flickable
        anchors.fill: parent
        contentHeight: col.height
        Column {
            id: col
            anchors.left: parent.left
            anchors.right: parent.right
            spacing: 16

            Button {
                id: themeButton
                text: qsTr("Switch to '%1' theme").arg(Theme.mode === Theme.Light ? "dark" : "light")
                width: style.buttonWidthMedium
                anchors.horizontalCenter: parent.horizontalCenter
                onClicked: Theme.mode = (Theme.mode === Theme.Light ? Theme.Dark : Theme.Light)
            }

            Column {
                anchors.left: parent.left
                anchors.right: parent.right
                // Note that you can use a Colorized Image, as
                // a regular border image
                ColorizedImage {
                    color: Theme.accentColor
                    anchors.right: parent.right
                    anchors.left: parent.left

                    leftBorder: 40
                    rightBorder: 20

                    source: "../../images/bubble.png"

                    Label {
                        anchors.fill: parent
                        anchors.leftMargin: 70
                        anchors.topMargin: 20
                        anchors.rightMargin: 20
                        text: qsTr("This is what a themed speech bubble might look like!")
                        font.pixelSize: Theme.fontSizeLarge
                        font.family: "Nokia Pure Headline"
                        color: Theme.backgroundColor
                        wrapMode: "Wrap"
                    }
                }
                Label {
                    text: qsTr("Accent color")
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                Column {
                    id: label
                    anchors.left: parent.left
                    anchors.right: parent.right
                    Label {
                        text: qsTr("Hue")
                        anchors.left: parent.left
                        anchors.right: parent.right
                    }
                    Slider {
                        id: hue
                        anchors.left: parent.left
                        anchors.right: parent.right
                        onValueChanged: Theme.accentColor = Qt.hsla(hue.value, sat.value, lum.value, 1)
                        value: 0.5
                    }
                }
                Column {
                    anchors.left: parent.left
                    anchors.right: parent.right
                    Label {
                        text: qsTr("Saturation")
                        anchors.left: parent.left
                        anchors.right: parent.right
                    }
                    Slider {
                        id: sat
                        anchors.left: parent.left
                        anchors.right: parent.right
                        value: 1
                        onValueChanged: Theme.accentColor = Qt.hsla(hue.value, sat.value, lum.value, 1)

                    }
                }
                Column {
                    anchors.left: parent.left
                    anchors.right: parent.right
                    Label {
                        text: qsTr("Value")
                        anchors.left: parent.left
                        anchors.right: parent.right
                    }
                    Slider {
                        id: lum
                        anchors.left:parent.left
                        anchors.right:parent.right
                        value: 0.5
                        onValueChanged: Theme.accentColor = Qt.hsla(hue.value, sat.value, lum.value, 1)
                    }
                }


                Label {
                    text: qsTr("Theme object properties")
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                Label { width: parent.width; text: qsTr("mode: Theme.%1").arg(Theme.mode == Theme.Light ? "Light" : "Dark"); font.pixelSize: Theme.fontSizeSmall }
                Repeater {
                    model: [
                        'accentColor','foregroundColor','backgroundColor',
                        'fontFamilyRegular','fontFamilyLight','fontFamilyBold',
                        'fontSizeExtraLarge','fontSizeLarge','fontSizeMedium','fontSizeSmall',
                        'iconSizeExtraLarge','iconSizeLarge','iconSizeMedium','iconSizeSmall',
                        'pageMargin',
                        'paddingExtraLarge','paddingLarge','paddingMedium','paddingSmall','paddingExtraSmall',
                        'minTouchWidth','minTouchHeight','__showDebugRect' ]

                    Label { width: parent.width; text: modelData+": "+Theme[modelData]; font.pixelSize: Theme.fontSizeSmall }
                }

                Label {
                    text: qsTr("Color Palette")
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                ListThumbnailItem {
                    id: accentItem
                    property color delegateColor: Theme.accentColor
                    width: parent.width
                    title: 'accentColor'
                    subtitle: "R:"+Math.round(delegateColor.r*255)+" G:"+Math.round(delegateColor.g*255)+" B:"+Math.round(delegateColor.b*255)
                    text: delegateColor
                    thumbnailItem: Rectangle { color: accentItem.delegateColor; width: 48; height: 48 }
                }
                Repeater {
                    model: [
                        {'name': 'black', 'color': '#000000'}, {'name': 'extraExtraDark', 'color': '#101010'}, {'name': 'extraDark', 'color': '#242424'},
                        {'name': 'dark', 'color': '#383838'}, {'name': 'regular', 'color': '#808080'}, {'name': 'light', 'color': '#acacac'},
                        {'name': 'extraLight', 'color': '#d8d8d8'}, {'name': 'extraExtraLight', 'color': '#ececec'}, {'name': 'white', 'color': '#ffffff'}
                    ]
                    ListThumbnailItem {
                        property color delegateColor: modelData.color
                        width: parent.width
                        title: modelData.name
                        subtitle: "R:"+Math.round(delegateColor.r*255)+" G:"+Math.round(delegateColor.g*255)+" B:"+Math.round(delegateColor.b*255)
                        text: delegateColor
                        thumbnailItem: Rectangle { color:delegateColor; width: 48; height: 48 }
                    }
                }
            }
        }
    }
    ScrollDecorator {
        id: scrollDecorator
        flickableItem: flickable
    }
}
