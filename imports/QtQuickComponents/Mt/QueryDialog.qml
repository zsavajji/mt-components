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
import "Style"

/*!
    \qmlclass QueryDialog
    \inherits CommonDialog
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup core-and-chrome
    \brief Component used to query information from the user.
    \since QtQuickComponents.Mt 1.0

    QueryDialog is used to ask a question to the user. It is composed by a
    title (which consists of a title text, an icon or both), a message body
    and buttons for accepting and rejecting the dialog.

    \qml
        QueryDialog {
            titleText: "Confirmation"
            acceptButtonText: "Ok"
            rejectButtonText: "Cancel"
            message: "Are you sure?"
        }
    \endqml
 */

CommonDialog {
    id: root

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::QueryDialog::message

        This property holds the message shown in the dialog content area.

        The default value is \c "".
    */
    property alias message: query.text

    /*!
        This property is DEPRECATED. Use CommonDialog.iconSource instead.
     */
    property url icon

    /*! \internal */
    onIconChanged: {
        console.log("QueryDialog.icon is deprecated. Use CommonDialog.iconSource instead.");
        iconSource = icon;
    }

    /********************** PRIVATE *************************/
    /*! \internal */
    property QueryDialogStyle style: QueryDialogStyle {}
    /*! \internal */
    property alias platformStyle: root.style // deprecated (use "style" property)

    flickableContent: Flickable {
        id: flickable

        clip: true
        contentHeight: query.height

        Text {
            id: query
            width: flickable.width
            font.family: root.style.messageFontFamily
            font.pixelSize: root.style.messageFontPixelSize
            font.weight: root.style.messageFontWeight
            color: root.style.messageTextColor
            wrapMode: Text.WordWrap
        }
    }
}
