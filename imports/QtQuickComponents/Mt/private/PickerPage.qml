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
import "../Style"


Page {
    id: root
    style: PickerPageStyle {}

    /*! \qmlproperty string QtQuickComponents.Mt1.0::PickerPage::titleText

        The title text for the page if the value is not \c null.
    */
    property alias titleText: titleLabel.text

    /*!
        \qmlproperty Button QtQuickComponents.Mt1.0::PickerPage::acceptButton

        This property holds the accept button in the page.
     */
    property alias acceptButton: acceptButton

    /*!
        \qmlproperty Button QtQuickComponents.Mt1.0::PickerPage::rejectButton

        This property holds the reject button in the page.
     */
    property alias rejectButton: rejectButton

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::PickerPage::acceptButtonText

        This property holds the text of the accept button in the page.

        The default value is \c "".

        This property is provided for convenience. It is an alias to \c acceptButton.text.

        \sa acceptButton
    */
    property alias acceptButtonText: acceptButton.text

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::PickerPage::rejectButtonText

        This property holds the text of the reject button in the page.

        The default value is \c "".

        This property is provided for convenience. It is an alias to \c rejectButton.text.

        \sa rejectButton
    */
    property alias rejectButtonText: rejectButton.text

    /*!
        \qmlproperty Item QtQuickComponents.Mt1.0::PickerPage::content

        This property holds the content of the PickerPage.
    */
    property alias content: contentItem.data

    /*!
        This signal is emitted when the user accepts the page's request or the accept() method is called.

        \sa rejected()
    */
    signal accepted

    /*!
        This signal is emitted when the user rejects the page's request or the reject() method is called.

        \sa accepted()
    */
    signal rejected

    /********************** PRIVATE *************************/
    /*! \internal */
    property alias __separatorVisible: separator.visible

    Item {
        id: headerItem

        anchors {
            top: parent.top
            topMargin: root.style.headerTopMargin
            left: parent.left
            right: parent.right
        }

        height: root.style.headerHeight

        Text {
            id: titleLabel

            anchors.baseline: parent.top
            anchors.baselineOffset:  root.style.titleBaselineOffset
            anchors.left: parent.left

            visible: text != ""

            font.family: Theme.fontFamilyLight
            font.pixelSize: Theme.fontSizeExtraLarge
            color: Theme.foregroundColor
        }

        Rectangle {
            id: separator

            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right

            height: 2
            color: Theme.accentColor
        }
    }

    Item {
        id: contentItem
        anchors.top: headerItem.bottom
        anchors.bottom: buttonsPane.top

        anchors.left: parent.left
        anchors.right: parent.right

        clip: true
    }

    Item {
        id: buttonsPane

        anchors.left: parent.left
        anchors.right: parent.right

        anchors.bottom: parent.bottom
        anchors.bottomMargin: root.style.buttonPaneMargin

        height: root.style.buttonPaneHeight

        Row {
            id: buttonRow
            spacing: 20
            anchors.fill: parent

            ToolButton {
                id: rejectButton
                anchors.verticalCenter: parent.verticalCenter
                visible: text != ""
                width: acceptButton.visible ? style.buttonWidthSmall : rejectButton.contentFitWidth

                onClicked: reject()
            }

            ToolButton {
                id: acceptButton
                anchors.verticalCenter: parent.verticalCenter
                visible: text != ""
                width: rejectButton.visible ? style.buttonWidthSmall : acceptButton.contentFitWidth

                highlighted: true

                onClicked: accept()
            }
        }
    }

    function reject() {
        pageStack.pop()
        rejected();
    }

    function accept() {
        pageStack.pop()
        accepted();
    }
}
