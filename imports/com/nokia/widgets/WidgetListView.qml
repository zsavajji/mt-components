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
// Autor: Thomas Kaspar <thomas.kaspar@nokia.com>
// Autor: Oleksii Serdiuk <oleksii.serdiuk@nokia.com>

import QtQuick 2.0

/*!
    \ingroup widgets
    \inqmlmodule com.nokia.widgets 1.0
    \since 1.0
    \brief Displays a vertical list of JSON DB objects using line widgets.

    WidgetListView provides a preconfigured view for displaying list of
    JSON DB objects. It uses \l AutoLineWidget as its \l {ListView::}
    {delegate} by default.

    \chapter Using WidgetListView

    Use \l appendObject() method to add objects to the list.

    Also, you can provide your own ListModel but WidgetListView
    requires that this model has a specific structure. All elements
    inside it must have \c dataObject property that conatins a JSON DB
    object and can have \c checked property that will be used when
    \l checkable is set to \c true. An example of valid ListModel:
    \code
        ListModel {
            id: mymodel

            ListElement {
                dataObject: { _type: "com.nokia.mp.contacts.Contact", ... }
                cehcked: false
            }
            ListElement {
                dataObject: { _type: "com.nokia.mp.messaging.TextMessage", ... }
                cehcked: true
            }
        }
    \endcode

    \chapter Performance Advice

    \warning Beware that WidgetListView uses \l AutoLineWidget as its
    \l {ListView::} {delegate} by default. This adds an overhead of
    autodetection and dynamic object creation every time a delegate is
    instantiated.

    If you only display a list of JSON DB objects of type \c Whatever
    it is strongly recommended to set \c WhateverLineWidget as the
    \l {ListView::} {delegate}. Here's an example on how to do it:
    \code
        WidgetListView {
            ...
            delegate: WhateverLineWidget {
                // Filling widget's properties with data from the model
                dataObject: model.dataObject
                checked: model.checked || false

                // Binding list view's properties to corresponding widget's properties
                // This enables dynamic enabling and disabling of default actions and checkable mode
                defaultActionsEnabled: ListView.view.defaultActionsEnabled
                checkable: ListView.view.checkable // If you don't need checkable mode you can skip this line

                // Firing itemClicked() signal with delegate's index when delegate was clicked
                onClicked: ListView.view.itemClicked(index) // If you don't use itemClicked() signal you can skip this line
                // Updating checked property in our model if the item was (un)checked
                // If you don't need checkable mode you can skip this line
                onCheckedChanged: ListView.view.model.setProperty(index, "checked", checked)
            }
       }
    \endcode

    This should improve the performance of the list.
 */

ListView {
    id: root

    /*!
        If this property is set to \c true the widgets in the list will
        become checkable.

        \sa BaseLineWidget::checkable
     */
    property bool checkable: false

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
            WidgetListView {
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
    function appendObject(dataObject, checked/*, expanded*/) {
        model.append({ "dataObject": dataObject, "checked": checked || false}) //, "expanded": expanded});
//        var obj = { "dataObject": dataObject, "checked": checked || false}
//        console.log(JSON.stringify(obj))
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
    snapMode: ListView.SnapToItem
    clip: true

    ListModel {
        id: widgetModel
    }

    Component {
        id: widgetDelegate
        AutoLineWidget {
            dataObject: model.dataObject
            checked: model.checked || false
            checkable: ListView.view.checkable
//            expanded: model.expanded
            defaultActionsEnabled: ListView.view.defaultActionsEnabled

            onClicked: ListView.view.itemClicked(index)
            onCheckedChanged: ListView.view.model.setProperty(index, "checked", checked)
//            onExpandedChanged: {
//                console.log("AAAAAAAAAAAAAAAAAAA: " + expanded)
//                ListView.view.model.setProperty(index, "expanded", expanded)
//            }
        }
    }
}
