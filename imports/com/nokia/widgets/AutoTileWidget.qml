/****************************************************************************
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
// Author: Oleksii Serdiuk <oleksii.serdiuk@nokia.com>

import QtQuick 2.0

/*!
    \ingroup widgets
    \inqmlmodule com.nokia.widgets 1.0
    \since 1.0
    \brief Loads correct tile widget based on JSON DB object's \c _type field.

    This widget should be used when type of JSON DB object isn't known
    in advance.

    Technically, this widget is a continer that uses
    \l WidgetFactory::getTileWidget() method to autodetect and create
    a widget of needed type. You can refer to
    \l {How Autodetection Works} section in WidgetFactory documentation
    to get more information on autodetection process.

    Please, refer to \l BaseTileWidget documentation for the description
    of properties, signals and methods.
 */

Item {
    id: root

    /*! See \l {BaseTileWidget::} {dataObject} in \l BaseTileWidget. */
    property variant dataObject
    /*! See \l {BaseTileWidget::} {defaultActionsEnabled} in \l BaseTileWidget. */
    property bool defaultActionsEnabled

    /*! See \l {BaseTileWidget::} {clicked} in \l BaseTileWidget. */
    signal clicked()
    /*! See \l {BaseTileWidget::} {shortcutClicked} in \l BaseTileWidget. */
    signal shortcutClicked()
    /*! See \l {BaseTileWidget::} {pressAndHold} in \l BaseTileWidget. */
    signal pressAndHold()
    /*! See \l {BaseTileWidget::} {shortcutPressAndHold} in \l BaseTileWidget. */
    signal shortcutPressAndHold()

    // "Forwarding" properties
    onDataObjectChanged: {
        if (Qt.isQtObject(__obj))
            __obj.dataObject = dataObject;
    }
    onDefaultActionsEnabledChanged: {
        if (Qt.isQtObject(__obj))
            __obj.defaultActionsEnabled = defaultActionsEnabled;
    }

    width: childrenRect.width
    height: childrenRect.height

    WidgetFactory { id: widgetFactory }

    // Forwarding the signals
    Connections {
        id: connections
        ignoreUnknownSignals: true

        onClicked: root.clicked()
        onShortcutClicked: root.shortcutClicked()
        onPressAndHold: root.pressAndHold()
        onShortcutPressAndHold: root.shortcutPressAndHold()
    }

    // Forwarding properties back and forth by binding them
    Binding { target: __obj; property: "defaultActionsEnabled"; value: root.defaultActionsEnabled }
    Binding { target: root; property: "defaultActionsEnabled"; value: __obj.defaultActionsEnabled }

    /*!
        \internal

        Holds widget that was autodetected and loaded.

        \warning This property was created for internal use.
     */
    property Item __obj
    Component.onCompleted: {
        __obj = widgetFactory.getTileWidget(root, {
                                                "dataObject": root.dataObject,
                                                "defaultActionsEnabled": root.defaultActionsEnabled
                                            })
        if (__obj !== null) {
            connections.target = __obj;
        }
    }
}
