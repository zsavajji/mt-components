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
import QtQuickComponents.Mt 1.0        // libcomponentsplugin.so
import QtQuickComponents.Mt.Theme 1.0
import "Style"

/*!
    \qmlclass CommonDialog
    \inherits Dialog
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup core-and-chrome
    \brief CommonDialog provides a common base implementation for standard dialogs.
    \since QtQuickComponents.Mt 1.0

    CommonDialog provides a common base implementation for standard dialogs.

    \section1 Header
    Dialog header contains an icon or thumbnail, a textual title and a header
    line.

    Use iconSource or iconItem for rounded (squircle) icons and
    thumbnailSource or thumbnailItem for rectangular thumbnails. Notice that
    icons and thumbnails are laid out differently in the header.

    Setting the source is a convenient way to show an icon or thumbnail in
    the header. Since scaling is rarely the desired behavior, SelectionDialog
    does not scale the them. If you want to scale the image or otherwise have
    more control over the item, you may use components instead.

    \section1 Content
    Dialog content can be optionally flickable, in which case CommonDialog
    also automatically provides a scroll decorator and a footer line. These
    become visible when the content is larger than the content area.

    \section1 Footer
    Dialog footer contains a pair of buttons.

    Below is an example of a settings dialog with switches:

    \qml
        CommonDialog {
            id: settingsDialog

            titleText: "Settings dialog"
            iconSource: "images/settings.png"
            acceptButton.text: "Ok"
            rejectButton.text: "Cancel"

            flickableContent: Flickable {
                id: flickable
                clip: true
                contentHeight: column.height
                Column {
                    id: column
                    spacing: Theme.paddingMedium
                    Repeater {
                        model: 8
                        Switch {
                            text: modelData
                            width: flickable.width
                        }
                    }
                }
            }
        }
    \endqml

    \sa QueryDialog, SelectionDialog
 */

Dialog {
    id: root

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::CommonDialog::titleText

        This property holds the title text shown in the header.

        The default value is \c "".
    */
    property alias titleText: titleLabel.text

    /*!
        This property holds the source of an icon shown in the header.

        Setting iconSource is a convenient way to show an icon in the header.
        Notice that since scaling is rarely desired, SelectionDialog does not
        scale the icon. If you want to scale the icon or otherwise have more
        control over the item, you may use iconItem instead.

        \sa iconItem
    */
    property url iconSource

    /*!
        This property holds the source of a thumbnail shown in the header.

        Setting thumbnailSource is a convenient way to show a thumbnail in the header.
        Notice that since scaling is rarely desired, SelectionDialog does not
        scale the thumbnail. If you want to scale the thumbnail or otherwise have more
        control over the item, you may use thumbnailItem instead.

        \sa thumbnailItem
    */
    property url thumbnailSource

    /*!
        This property holds the component to use as an icon shown in the header.

        \sa iconSource
    */
    property Component iconItem: null

    /*!
        This property holds the component to use as a thumbnail shown in the header.

        \sa thumbnailSource
    */
    property Component thumbnailItem: null

    /*!
        \qmlproperty Button QtQuickComponents.Mt1.0::CommonDialog::acceptButton

        This property holds the accept button in the footer.
     */
    property alias acceptButton: acceptButton

    /*!
        \qmlproperty Button QtQuickComponents.Mt1.0::CommonDialog::rejectButton

        This property holds the reject button in the footer.
     */
    property alias rejectButton: rejectButton

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::CommonDialog::acceptButtonText

        This property holds the text of the accept button in the footer.

        The default value is \c "".

        This property is provided for convenience. It is an alias to \c acceptButton.text.

        \sa acceptButton
    */
    property alias acceptButtonText: acceptButton.text

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::CommonDialog::rejectButtonText

        This property holds the text of the reject button in the footer.

        The default value is \c "".

        This property is provided for convenience. It is an alias to \c rejectButton.text.

        \sa rejectButton
    */
    property alias rejectButtonText: rejectButton.text

    /*!
        \qmlproperty Flickable QtQuickComponents.Mt1.0::CommonDialog::flickableContent

        This property optionally holds flickable content.

        If flickable content is set, SelectionDialog automatically provides a scroll
        decorator and a footer line that becomes visible when there is more content
        than fits the content area.
    */
    property alias flickableContent: content.flickable

    /*! \internal */
    property CommonDialogStyle style: CommonDialogStyle {}
    /*! \internal */
    property alias platformStyle: root.style // deprecated (use "style" property)

    header: Item {
        width: parent.width
        height: root.style.titleTopMargin + root.style.titleBottomMargin +
                (loader.visible ? loader.height : root.style.titleHeight)

        Row {
            id: row
            spacing: root.style.titleSpacing
            anchors.fill: parent
            anchors.topMargin: root.style.titleTopMargin
            anchors.bottomMargin: root.style.titleBottomMargin
            anchors.leftMargin: loader.isIcon ? root.style.titleIconOffset : loader.visible ? root.style.titleThumbnailOffset : 0

            Loader {
                id: loader

                property bool isIcon: root.iconSource != "" || root.iconItem
                property bool sourced: isIcon ? root.iconSource != "" : root.thumbnailSource != ""
                property Component customComponent: (isIcon ? root.iconItem : root.thumbnailItem)

                width: status === Loader.Ready ? (sourced ? item.sourceSize.width : item.width) : 0
                height: status === Loader.Ready ? (sourced ? item.sourceSize.height : item.height) : 0

                visible: sourced || customComponent
                sourceComponent: sourced ? defaultComponent : customComponent

                Component {
                    id: defaultComponent
                    Image { source: loader.isIcon ? root.iconSource : root.thumbnailSource }
                }
            }

            Text {
                id: titleLabel
                visible: text != ""
                anchors.baseline: parent.bottom
                anchors.baselineOffset: loader.isIcon ? -root.style.titleTextOffset : 0
                font.family: root.style.titleFontFamily
                font.pixelSize: root.style.titleFontPixelSize
                font.capitalization: root.style.titleFontCapitalization
                font.weight: root.style.titleFontWeight
                color: root.style.titleTextColor
            }
        }

        Rectangle {
            id: headerLine

            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.leftMargin: -root.style.leftMargin + Theme.pageMargin
            anchors.right: parent.right
            anchors.rightMargin: -root.style.rightMargin + Theme.pageMargin

            height: 1

            color: Theme.accentColor
        }
    }

    content: Item {
        id: content

        /*! \internal */
        property Flickable flickable: null

        width: parent.width
        height: flickable ? Math.min(__contentMaxHeight, flickable.contentHeight) : 0

        /*! \internal */
        onFlickableChanged: {
            if (flickable) {
                flickable.parent = content;
                flickable.anchors.fill = content;
            }
        }

        Rectangle {
            id: footerLine

            anchors.bottom: content.flickable ? content.flickable.bottom : undefined
            anchors.bottomMargin: -1
            anchors.left: parent.left
            anchors.leftMargin: -root.style.leftMargin + Theme.pageMargin
            anchors.right: parent.right
            anchors.rightMargin: -root.style.rightMargin + Theme.pageMargin

            height: 1

            color: Theme.accentColor
            visible: content.flickable && content.flickable.contentHeight > __contentMaxHeight
        }

        ScrollDecorator {
            id: scrollDecorator
            flickableItem: content.flickable
            anchors.rightMargin: -root.style.rightMargin
        }
    }

    footer: ToolButtonRow {
        id: buttonRow
        style.buttonRowLeftMargin: 0
        style.buttonRowRightMargin: 0
        height: Math.max(rejectButton.height, acceptButton.height)
                + root.style.buttonsTopMargin + root.style.buttonsBottomMargin

        ToolButton {
            id: rejectButton
            onClicked: reject()
            visible: text != ""
        }

        ToolButton {
            id: acceptButton
            onClicked: accept()
            visible: text != ""
        }
    }
}
