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

// import ".." causes abort
//import ".."

Item {
    id: iconBox

    property string iconSource
    property Item iconItem: null

    onIconItemChanged: {
        if (!iconItem || !!iconSource)
            return;
        iconItem.parent = iconBox;
        iconItem.anchors.centerIn = iconBox;
    }

    visible: iconItem != null || !!iconSource

    Loader {
        sourceComponent: !!iconSource ? iconComponent : null
        anchors.fill: parent

        Component {
            id: iconComponent
            Image {
                source: iconSource || ""
            }
        }
    }

    //DebugRect{objectName: "icon";color:"transparent"}
}
