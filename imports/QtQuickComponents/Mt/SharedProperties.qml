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
import "private/SharedProperties.js" as SharedProperties

/*!
    \qmlclass SharedProperties
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup core-and-chrome
    \brief A Component that allows exchanging data inside an application.
    \since QtQuickComponents.Mt 1.0

    The SharedProperties component allows exchanging data inside an application.
    It provides the possibilty of communication inside an application without using
    external interfaces like databases or notions.

    Updating exchanged data between two SharedProperties Components doesn't work
    automatically. There is no property binding between the get and set function.
    In this case the developer has to update the data by using events.

    Communication between two pages:
    \qml
    Page {
        SharedProperties {
            id: idSharedProperties
        }

        Button {
            onClicked: idSharedProperties.set("myKey", "myData")
        }
    }

    Page {
        SharedProperties {
            id: idOtherSharedProperties
        }

        onStatusChnaged: {
            if(status == PageStatus.Activating) {
                console.log(idOtherSharedProperties.get("myKey"));
            }
        }
    }
    \endqml

    Only SharedProperties components with the same \c group can exchange data. If
    no group is set the \c default group will be used. All SharedProperties Components
    with the same group have to use the same \c bool value for their stored property.
    Data saved with stored = true is not using the same storage like data saved
    with stored = false.

    Limitation

    Exchanging ids is only in stored = false mode possible. In the other case only
    types known in JavaScript are allowed.
*/
QtObject {
    id: root

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::SharedProperties::group

        Specifies the \c group in which the exchange of data will be done.
    */
    property string group: "default"

    /*!
        \qmlproperty bool QtQuickComponents.Mt1.0::SharedProperties::stored

        The \c stored property allows this group to write data to the Object that
        could be used for state saving. If a group has the value \c true for stored
        all SharedProperties items with the same group have to be set to stored = true.
        SharedProperties is using for stored = true and stored = false different storages.
    */
    property bool stored: false

    /*!
        \qmlmethod variant QtQuickComponents.Mt1.0::SharedProperties::get(string key, variant defaultValue)

        The \c get function returns an existing value according to the given \c
        key and to the \c group property. In case there is no value stored it
        tries to return the \c defaultValue. If the \c defaultValue is not set
        the function will return \c Null.
    */
    function get(key, defaultValue) {
        if(root.contains(key)) {
            if(root.stored) {
                return SharedProperties.storedProperties[root.__createKey(key)];
            }
            else {
                return SharedProperties.properties[root.__createKey(key)];
            }
        }
        else if(typeof(defaultValue) != "undefined") {
            return defaultValue;
        }
        else {
            return Null;
        }
    }

    /*!
        \qmlmethod void QtQuickComponents.Mt1.0::SharedProperties::set(string key, variant value)

        The set function writes the \c value to the properties storage. If there
        already exists an entry with the same key the old value will be overwritten
        by the new one.
    */
    function set(key, value) {
        if(root.stored) {
            SharedProperties.storedProperties[root.__createKey(key)] = value;
        }
        else {
            SharedProperties.properties[root.__createKey(key)] = value;
        }
    }

    /*!
        \qmlmethod bool QtQuickComponents.Mt1.0::SharedProperties::remove(string key)

        The remove function removes an existing entry from the global properties
        storage. It returns \c true if deleting was successfully which means that
        key and value were available before removing.
    */
    function remove(key) {
        if(root.contains(key)) {
            if(root.stored) {
                delete SharedProperties.storedProperties[root.__createKey(key)];
            }
            else {
                delete SharedProperties.properties[root.__createKey(key)];
            }

            return true;
        }
        else {
            return false;
        }
    }

    /*!
        \qmlmethod bool QtQuickComponents.Mt1.0::SharedProperties::contains(string key)

        The contains function returns \c true if the given \c key is available in
        the current group.
    */
    function contains(key) {
        if(root.stored) {
            return (typeof(SharedProperties.storedProperties[root.__createKey(key)]) != "undefined");
        }
        else {
            return (typeof(SharedProperties.properties[root.__createKey(key)]) != "undefined");
        }
    }

    /*!
        \internal
        \qmlmethod variant QtQuickComponents.Mt1.0::SharedProperties::__getAll()

        This function returns the whole content stored inside of the SharedProperties
        component of all groups. This will be used mainly to get all the data for
        saving states.
    */
    function __getAll() {
        return SharedProperties.storedProperties;
    }

    /*!
        \internal
        \qmlmethod void QtQuickComponents.Mt1.0::SharedProperties::__setAll(variant properties)

        This function sets and overwrites the whole content stored inside of the
        SharedProperties component of all groups. This will be used mainly to
        restore saved states.
    */
    function __setAll(properties) {
        SharedProperties.storedProperties = properties;
    }

    /*!
        \internal
        \qmlmethod string QtQuickComponents.Mt1.0::SharedProperties::__createKey(key)

        Creates a key useing the current \c group and the \c key parameter.
    */
    function __createKey(key) {
        return root.group + "_" + key;
    }

    Component.onCompleted: {
        // Checks if the group is empty. In this case the default group will be
        // used.
        if(root.group == "") {
            root.group = "default";
        }
    }
}
