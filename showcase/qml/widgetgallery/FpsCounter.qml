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

Rectangle {
    id: fpsItem
    color: "black"
    width: 35
    height: 20

    Loader {
        anchors.fill: parent
        sourceComponent: parent.visible ? fpsComp : undefined

        Component {
            id: fpsComp
            Item {
                property int dummy: 0
                property int fpsCount: 0

                Text {
                    id: fpsText
                    color: "white"
                    anchors.centerIn: parent
                }
                NumberAnimation on dummy {
                    duration: 500
                    from: 0
                    to: 10000
                    loops: Animation.Infinite
                }
                onDummyChanged: fpsCount++;

                Timer {
                    interval: 1000
                    repeat: true
                    running: true
                    onTriggered: {
                        fpsText.text = parent.fpsCount;
                        parent.fpsCount = 0;
                    }
                }
            }
        }
    }
}
