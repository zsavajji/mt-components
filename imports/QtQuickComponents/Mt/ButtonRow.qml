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
import "private/ButtonGroup.js" as Private
import "private/Screen.js" as Screen

/*!
    \qmlclass ButtonRow
    \inherits Row
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup buttons-and-controls
    \brief A ButtonRow allows you to group Buttons in a row. It provides a selection-behavior as well.
    \since QtQuickComponents.Mt 1.0

    The ButtonRow component is a container for buttons and items with the checked property.
    It makes the child items equal-wide and arranges them in a horizontal row. RadioButton
    and checkable button components can be made mutually exclusive in a ButtonRow with the
    exclusive property.

    \section1 Creating a ButtonRow

    The code snippet below illustrates how to create a ButtonRow component that
    contains three buttons. The ButtonRow's \c exclusive property is not set, so it
    is \c true by default, and thus its child buttons are \c checkable. In
    addition, the 'b2' button is set to \c checked.

    \snippet src/snippets/snippet-buttonrow.qml 0

    The screenshot below illustrates the result of the code snippet.

    // TODO: add image
*/

Item {
    id: root

    /*!
        Property default is \c true

        Indicates whether or not the ButtonRow's buttons are mutually exclusive,
        that is, only one button can be checked at a time. If the exclusive value is true,
        the buttons are checkable and mutually exclusive; otherwise not.
    */
    property alias exclusive: eg.enabled

    /*!
        Contains the currently checked \l Button or the last
        button checked if \c exclusive is set to false.
    */
    property alias checkedButton: eg.checkedItem

    /********************** PRIVATE *************************/
    /*! \internal */
    property ButtonStyle style: ButtonStyle {}
    /*! \internal */
    property alias platformStyle: root.style // deprecated (use "style" property)
    /*! \internal */
    default property alias data: row.data
    /*! \internal */
    property bool __buttonRow: true // Layout hint used by ToolBarLayout

    width: style.buttonWidthLarge
    height: style.buttonHeight

    Row {
        id: row

        property alias checkedButton: eg.checkedItem

        spacing: style.buttonRowSpacing
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: style.buttonRowLeftMargin
        anchors.rightMargin: style.buttonRowRightMargin
        anchors.verticalCenter: parent.verticalCenter
    }

    ExclusiveGroup { id: eg }

    Component.onCompleted: {
        var stylePositions = {
            single: "",
            first: "_row_left",
            middle: "_row_centre",
            last: "_row_right" };

        Private.create(row, {
            prepareItem: function(item) {
               if (item["checkable"] !== undefined) {
                   if (item["__behavior"] !== undefined)
                       item.__behavior.clickToUncheck = Qt.binding(function () { return !eg.enabled })
                   if (root.exclusive)
                       item.checkable = true
                   eg.addCheckable(item)
               }
            },
            cleanItem: function(item, destroying) {
               // Revert this commit once QTBUG-22535 has been fixed
               if (!destroying)
                   eg.removeCheckable(item)
            },
            setPosition: function(button, position, index) {
                if (button.visible && Private.isButton(button))
                    button.style.position = stylePositions[position];
            },
            resizeChildren: function() {
               var extraPixels = row.width % Private.visibleButtons;
               var spacingPixels = (Private.visibleButtons - 1) * row.spacing / Private.visibleButtons;
               var buttonSize = (row.width - extraPixels) / Private.visibleButtons - spacingPixels;
               Private.buttons.forEach(function(item, i) {
                   if (!item || !item.visible || !Private.isButton(item))
                       return;
                   if (extraPixels > 0) {
                       item.width = buttonSize + 1;
                       extraPixels--;
                   } else {
                       item.width = buttonSize;
                   }
               });
           }
        });
        screen.currentOrientationChanged.connect(Private.updateButtons);
    }

    Component.onDestruction: {
        screen.currentOrientationChanged.disconnect(Private.updateButtons);
        Private.destroy();
    }
}
