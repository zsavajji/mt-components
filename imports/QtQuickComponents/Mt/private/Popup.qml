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

Item {
    id: root

    // api
    property alias visualParent: fader.visualParent

    // possible states: Opening, Open, Closing, Closed
    // Opening and Closing are used during animation (when the dialog fades/moves/pops/whatever in)
    property int status: DialogStatus.Closed

    // N9 port: a closed dialog stays in place at opacity 0, and Qt 5 delivers touches to
    // transparent items (Qt 4's QML didn't): it swallowed taps on whatever it covered.
    visible: status !== DialogStatus.Closed

    // private api
    property alias __fadeInDuration: fader.fadeInDuration
    property alias __fadeOutDuration: fader.fadeOutDuration
    property alias __fadeInDelay: fader.fadeInDelay
    property alias __fadeOutDelay: fader.fadeOutDelay
    property alias __fadeLevel: fader.fadeLevel

    function open() {
        __open();
    }

    function close() {
        if (status == DialogStatus.Open || status == DialogStatus.Opening)
            status = DialogStatus.Closing;
    }

    signal privateClicked

    QtObject {
        id: parentCache
        property QtObject oldParent: null
    }

    Component.onCompleted: {
        parentCache.oldParent = parent;
        fader.parent = parent;
        parent = fader;
    }

    //if this is not given, application may crash in some cases
    Component.onDestruction: {
        if (parentCache.oldParent != null) {
            parent = parentCache.oldParent
            fader.parent = root
        }
    }

    Fader {
        id: fader
        onPrivateClicked: root.privateClicked();

        MouseArea {
            anchors.fill: parent
            enabled: root.status == DialogStatus.Opening || root.status == DialogStatus.Closing
            z: Number.MAX_VALUE
        }
    }

    // Protected
    function __open() {
        if (status == DialogStatus.Closed || status == DialogStatus.Closing)
            status = DialogStatus.Opening;
    }

    //should be private
    function __fader() {
        return fader;
    }

}
