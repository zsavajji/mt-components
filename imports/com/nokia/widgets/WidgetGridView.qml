/****************************************************************************
**
** This file defines the base horisontal widget. Mainly used in lists.
**
** Copyright (C) 2011 Nokia Corporation and/or its subsidiary(-ies).
**
** This material, including documentation and any related
** computer programs, is protected by copyright controlled by
** Nokia Corporation. All rights are reserved. Copying,
** including reproducing, storing, adapting or translating, any
** or all of this material requires the prior written consent of
** Nokia Corporation. This material also contains confidential
** information which may not be disclosed to others without the
** prior written consent of Nokia Corporation.
**
****************************************************************************/
// Author: Thomas Kaspar <thomas.kaspar@nokia.com>
// Author: Oleksii Serdiuk <oleksii.serdiuk@nokia.com>

import QtQuick 2.0
import "UIConstants.js" as UI

/*!
    \ingroup widgets
    \inqmlmodule com.nokia.widgets 1.0
    \since 1.0
    \brief Displays a vertical list of JSON DB objects using line widgets.

    WidgetGridView provides a preconfigured view for displaying grid of
    JSON DB objects. It uses \l AutoTileWidget as its \l {GridView::}
    {delegate} by default.

    \chapter Using WidgetGridView

    Use \l appendObject() method to add objects to the list.

    Also, you can provide your own ListModel but WidgetGridView
    requires that this model has a specific structure. All elements
    inside it must have \c dataObject property that conatins a JSON DB
    object. An example of valid ListModel:
    \code
        ListModel {
            id: mymodel

            ListElement {
                dataObject: { _type: "com.nokia.mp.contacts.Contact", ... }
            }
            ListElement {
                dataObject: { _type: "com.nokia.mp.messaging.TextMessage", ... }
            }
        }
    \endcode

    \chapter Performance Advice

    \warning Beware that WidgetGridView uses \l AutoTileWidget as its
    \l {GridView::} {delegate} by default. This adds an overhead of
    autodetection and dynamic object creation every time a delegate is
    instantiated.

    If you only display a list of JSON DB objects of type \c Whatever
    it is strongly recommended to set \c WhateverTileWidget as the
    \l {GridView::} {delegate}. Here's an example on how to do it:
    \code
        WidgetGridView {
            ...
            delegate: WhateverTileWidget {
                // Filling widget's properties with data from the model
                dataObject: model.dataObject

                // Binding list view's properties to corresponding widget's properties
                // This enables dynamic enabling and disabling of default actions
                defaultActionsEnabled: ListView.view.defaultActionsEnabled

                // Firing itemClicked() signal with delegate's index when delegate was clicked
                // If you don't use itemClicked() signal you can skip this line
                onClicked: ListView.view.itemClicked(index)
            }
       }
    \endcode

    This should improve the performance of the list.
 */

GridView {
    id: root

    /*!
        Indicates whether the default actions propvided by the widgets
        in the view are executed.

        \sa BaseLineWidget::defaultActionsEnabled
    */
    property bool defaultActionsEnabled: true

    /*!
        This signal is fired when an item inside view is clicked. You
        can use \a index to get the item that was clicked:
        \code
            WidgetGridView {
                ...
                onItemClicked: {
                    console.debug(model.get(index));
                }
            }
        \endcode
     */
    signal itemClicked(int index)

    /*!
        Appends \a dataObject to list view model and sets its
        \a checked state.

        \sa clear()
     */
    function appendObject(dataObject) {
        model.append({ "dataObject": dataObject });
    }

    /*!
        Clears list view model. This is just a convenience method that
        calls \l {ListModel::clear()} {model.clear()}.
     */
    function clear() {
        model.clear()
    }

    model: widgetModel
    delegate: widgetDelegate

    cellWidth: UI.WIDGET_TILE_WIDTH + UI.WIDGET_TILE_SPACING
    cellHeight: UI.WIDGET_TILE_HEIGHT + UI.WIDGET_TILE_SPACING
    snapMode: GridView.SnapToRow
    clip: true

    ListModel {
        id: widgetModel
    }

    Component {
        id: widgetDelegate
        AutoTileWidget {
            dataObject: model.dataObject
            defaultActionsEnabled: ListView.view.defaultActionsEnabled

            onClicked: GridView.view.itemClicked(index)
        }
    }
}
