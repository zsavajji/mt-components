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
import "private" // PickerPage

/*!
    \qmlclass QtQuickComponents.Mt::ColorPickerPage
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup pickers

    The ColorPickerPage is a l{Page} that allows the user to select a color.

    \qml
    PageStack {
        id: pageStack
        Page {
            id: firstPage
            Button {
                id: colorButton
                text: "Select color"
                onClicked: pageStack.push(colorPickerPage)
            }

            Rectangle {
                id: coloredRect
                width: colorButton.width
                height: 20
                anchors.top: colorButton.bottom

                color: colorPickerPage.color
            }
        }

        ColorPickerPage {
            id: colorPickerPage
            titleText: "Select color"
            pageStack: mainStack

            acceptButtonText: "Ok"
            rejectButtonText: "Cancel"
        }

        Component.onCompleted: pageStack.push(firstPage)
    }
    \endqml
 */
PickerPage {

    /*!
        A read-only accessor for the color.
    */
    property color color

    content: ColorPicker {
        id: colorPicker

        anchors.centerIn: parent
    }

    onAccepted: color = colorPicker.color
}
