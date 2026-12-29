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
import "Style"
import "private/ImageProvider.js" as ImageProvider

/*!
    \qmlclass BusyIndicator
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup buttons-and-controls
    \since QtQuickComponents.Mt 1.0

    \brief Shows the progress of a task of an unknown duration.

    The size of the indicator can be defined via the style API. See examples below for more details.

    \qml
    BusyIndicator {
        id: indicator1
        running: true
    }
    \endqml

    \qml
    BusyIndicator {
        id: indicator2
        running: true
        style.size: "large"
    }
    \endqml
*/

// ### Display Entered / Exited! Pause animation when not "on display".
// ### LayoutDirection

Item {
    id: root

    /*!
        This property holds whether the busy indicator is currently running.

        The default value is \c false.
    */
    property bool running: false

    /*! \internal */
    property BusyIndicatorStyle style: BusyIndicatorStyle {}
    /*! \internal */
    property alias platformStyle: root.style // deprecated (use "style" property)

    implicitWidth: style.size == "small" ? 24 : style.size == "medium" ? 32 : 96;
    implicitHeight: implicitWidth

    Image {
        id: spinner
        property int index: 1
        source: ImageProvider.toImageUrl(root.style.spinnerFrames + "_" + root.implicitWidth + "_" + index)
        smooth: true

        NumberAnimation on index {
            from: 1; to: root.style.numberOfFrames
            duration: root.style.period
            running: root.running && root.visible
            loops: Animation.Infinite
        }
    }
}
