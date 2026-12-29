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
    \brief Exposes JavaScript API for autodetection and creation of widgets.

    This API might be useful if you need to autodetect and create a
    widget from JavaScript. It uses \c _type field of passed JSON DB
    object for autodetection. A \l GenericLineWidget will be created if
    widget cannot be detected or doesn't exist.

    WidgetFactory is used by \l AutoLineWidget and \l AutoTileWidget.

    \section1 How Autodetection Works

    The autodetection in \l getLineWidget() (and \l getTileWidget() if
    you replace \c Line with \c Tile in the explanation) works the
    following way:
    \list
        \o 1. A Type string after the last dot (.) is taken from JSON
              object's \c _type field.
        \o 2. A try is made to load \c TypeLineWidget component. If
              successful, step 3 is skipped.
        \o 3. \l GenericLineWidget component is loaded.\
        \o 4. An object with specified \a properties is created from
              the component and put inside \a parent.
    \endlist

    \section1 Usage Example

    Here's an example on how to use getLineWidget() method to create a
    widgets from JavaScript:

    \qml
        import QtQuick 2.0
        import com.nokia.widgets 1.0

        Item {
            id: root

            width: 320
            height: 480

            Item {
                id: placeholder

                height: childrenRect.height // Autoadjust height to fit children
                anchors {
                    top: parent.top
                    left: parent.left
                    bottom: parent.bottom
                    margins: 10
                }
            }

            WidgetFactory { id: factory }

            Component.onCompleted: {
                var properties = { "anchors.fill": placeholder, dataObject: { _type: "com.nokia.mp.CoreObject", displayName: "Some generic object", iconUrl: Qt.resolvedUrl("images/icon.png") } };
                factory.getLineWidget(placeholder, properties); // This will create GenericLineWidget and put it inside Item with placeholder id.
            }
        }
    \endqml
 */

QtObject {
    /*!
        Autodetects, creates and returns line widget. The widget is
        created inside a \a parent with specified \a properties.

        \a properties argument must be a JSON object that contains at
        least \c dataObject field.

        \sa getTileWidget(), {How Autodetection Works}, {Usage Example}
     */
    function getLineWidget(parent, properties)
    {
        return __getWidgetByData(parent, properties, "Line");
    }

    /*!
        Autodetects, creates and returns tile widget. The widget is
        created inside a \a parent with specified \a properties.

        \a properties argument must be a JSON object that contains at
        least \c dataObject field.

        \sa getLineWidget(), {How Autodetection Works}, {Usage Example}
     */
    function getTileWidget(parent, properties)
    {
        return __getWidgetByData(parent, properties, "Tile");
    }

    /*!
        \internal

        \warning For internal use.
     */
    function __getWidgetByType(type, kind)
    {
        if ((type === undefined) || (type === "CoreObject"))
            type = "Generic";
        var widget = Qt.createComponent(type + kind + "Widget.qml");
        if (widget.status == Component.Ready) {
            return widget;
        }
        console.debug("WidgetFactory: Unable to load widget for type", type, ": ", widget.errorString());
        widget = Qt.createComponent("Generic" + kind + "Widget.qml");
        if (widget.status == Component.Ready) {
            return widget;
        }
        console.debug("WidgetFactory: Unable to load generic widget:", widget.errorString());
        return null;
    }

    /*!
        \internal

        \warning For internal use.
     */
    function __getWidgetByData(parent, properties, kind)
    {
//        console.debug(JSON.stringify(properties.dataObject), kind);

        var widget = __getWidgetByType(__getObjectTypeName(properties.dataObject._type), kind);
        return widget.createObject(parent, properties);
    }

    /*!
        \internal

        \warning For internal use.
     */
    function __getObjectTypeName(objectNamespace)
    {
        return objectNamespace.split('.').pop();
    }
}
