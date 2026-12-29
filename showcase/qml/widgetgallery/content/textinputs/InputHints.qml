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
    id: hintsPage
    toolBar: commonTools
    title: "InputHints"

    property variant inputMethodHints: [
        "None",
        "NoPredictiveText",
        "NoAutoUppercase",
        "HiddenText",
        "PreferNumbers",
        "PreferUppercase",
        "PreferLowercase",
        "UppercaseOnly",
        "LowercaseOnly",
        "DialableCharactersOnly",
        "DigitsOnly",
        "FormattedNumbersOnly",
        "EmailCharactersOnly",
        "UrlCharactersOnly"
    ];

    Flickable {
        id: flickable
        contentWidth: contentArea.width; contentHeight: contentArea.height
        anchors.fill: parent

        Item {
            id: contentArea
            height: editorColumn.height + 15
            width: flickable.width

            Column {
                id: editorColumn
                width: parent.width
                spacing: 15

                Repeater {
                    model: hintsPage.inputMethodHints.length
                    Column {
                        width: parent.width
                        spacing: 5

                        Label {
                            anchors.left: parent.left
                            text: hintsPage.inputMethodHints[index]
                        }

                        TextField {
                            anchors.left: parent.left
                            anchors.right: parent.right
                            inputMethodHints: eval("Qt.Imh"+ hintsPage.inputMethodHints[index])
                        }
                    }
                }
            }
        }
    }
    ScrollDecorator {
        flickableItem: flickable
    }
}
