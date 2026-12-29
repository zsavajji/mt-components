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

Page  {
    toolBar: commonTools
    title: "TextField"
    anchors.fill: parent

    Flickable {
        // A Flickable is needed so the SIP can bring
        // the focused text fields to center.
        anchors.fill: parent
        contentWidth: width
        contentHeight: textfields.height

        Column {
            id: textfields
            width: parent.width
            height: childrenRect.height
            spacing: 10

            TextField {
                anchors.left: parent.left
                anchors.right: parent.right
                style.paddingRight: searchButton.width
                text: "http://www.customized.with.icon"

                MouseArea {
                    id: searchButton
                    width: parent.height
                    height: parent.height
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    Image {
                        id: searchImage
                        anchors.centerIn: parent
                        source: "../../images/search" + (parent.pressed ? "-pressed" : "") + ".png"
                    }
                    onClicked: console.log("Icon was clicked")
                    hoverEnabled: true
                }
            }

            TextField {
                anchors.left: parent.left
                anchors.right: parent.right
                placeholderText: "Basic TextField"
            }

            // TextField does not have a maximumLength property to limit the text
            // input - but a validator can be used with a regurlar expression to set
            // a limit to how many characters can be input
            TextField {
                id: validatorField
                property int maximumLength: 10

                anchors.left: parent.left
                anchors.right: parent.right

                validator: RegExpValidator { regExp: RegExp( ".{1," + validatorField.maximumLength + "}" ) }
                placeholderText: "Only accepts " + maximumLength + " characters"
            }

            TextField {
                anchors.left: parent.left
                anchors.right: parent.right
                readOnly: true
                text: "Read only"
            }

            TextField {
                anchors.left: parent.left
                anchors.right: parent.right
                text: "Disabled TextField"
                enabled: false
            }
        }
    }
}
