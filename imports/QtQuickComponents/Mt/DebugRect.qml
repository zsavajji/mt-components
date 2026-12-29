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
import QtQuickComponents.Mt.Theme 1.0

/*!
    \qmlclass DebugRect
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup core-and-chrome
    \since QtQuickComponents.Mt 1.0

    A semitransparent debug rectangle that can be used to inspect items'
    geometry
*/

Item {
    id: dbg
    anchors.fill: parent

    /*!
      The hex code of the color you want to display. This will be prepended with
      a pund sign and an alpha channel string, so this is max six hexadecimal
      characters
    */
    property variant color: undefined

    Loader {
        anchors.fill: parent
        sourceComponent: Theme.__showDebugRect ? debugRectComponent : undefined
        onLoaded: if (dbg.color != undefined) item.color = dbg.color

        Component {
            id: debugRectComponent
            Rectangle {
                id: debugRect
                // thanks to http://paulirish.com/2009/random-hex-color-code-snippets/
//                property string debugColor: Math.floor(Math.random()*16777215).toString(16)
                // hard-coded due to https://www.mzilla.nokia.com/show_bug.cgi?id=749
                property string debugColor: "ff0000"

                onDebugColorChanged: {
                    while( debugColor.length < 6 )
                        debugColor = '0'+debugColor;
                }

                color: "#33" +debugColor
                border.color: Qt.darker("#99" +debugColor,10)
                z: -1
                clip: true
                visible: Theme.__showDebugRect

                Text {
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    color: "black"
                    font.pixelSize: 8
                    text: dbg.objectName
                    opacity: 0.7
                    Rectangle {
                        z: -1
                        anchors.fill: parent
                        color: "white"
                    }
                }
            }
        }
    }
}
