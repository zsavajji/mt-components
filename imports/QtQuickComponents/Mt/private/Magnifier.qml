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
import "../shadereffects"
import "ImageProvider.js" as ImageProvider

Loader {
    id: root

    property variant contentCenter: Qt.point(0, 0)

    function show() {
        var nextParent = parent
        if (!__sourceSet) {
            // search for Window and root item
            // -> Window will be set as the source and root item as the parent
            while (nextParent.parent) {
                nextParent = nextParent.parent
                if (nextParent.hasOwnProperty("__isWindow")) {
                    __sourceItem = nextParent
                    __sourceSet = true
                }
            }
        }
        if (__sourceSet) {
            parent = nextParent // reparented to root in the first time
            visible = true
        } else {
            console.log("Magnifier.qml: Window not found!")
        }
    }

    function hide() {
        visible = false
    }

    // initialize to something not null in order to prevent lots of null checks
    property Item __sourceItem: parent
    property bool __sourceSet: false
    property variant __sourceCenter: __sourceItem.mapFromItem(null, contentCenter.x, contentCenter.y)

    x: Math.round(contentCenter.x - width / 2)
    y: Math.round(contentCenter.y - height / 2 - 50)
    z: Number.MAX_VALUE
    visible: false

    sourceComponent: visible ? shader : null

    Component {
        id: shader
        Item {
            // root item (Loader) follows the component size by default
            width: effectGlass.width
            height: effectGlass.height

            ShaderEffectSource {
                id: effectSource
                sourceItem: root.__sourceItem
                textureSize: Qt.size(sourceItem.width * scaleFactor, sourceItem.height * scaleFactor)
                property real scaleFactor: 1.25
            }

            ColorizedImage {
                id: effectGlass
                source: ImageProvider.toImageUrl("text-edit/magnifier-glass")
            }

            Image {
                id: effectMask
                source: ImageProvider.toImageUrl("text-edit/magnifier-mask")
            }

            ShaderEffect {
                id: magnifier

                property real xCenter: root.__sourceCenter.x / effectSource.sourceItem.width
                // +4 added to yCenter for compensating the asymmetry in the graphics
                property real yCenter: (root.__sourceCenter.y + 4) / effectSource.sourceItem.height
                property real xSize: width / effectSource.sourceItem.width
                property real ySize: height / effectSource.sourceItem.height
                property real scaleFactor: effectSource.scaleFactor

                property variant source: effectSource
                property variant glass: ShaderEffectSource { sourceItem: effectGlass; hideSource: true }
                property variant mask: ShaderEffectSource { sourceItem: effectMask; hideSource: true }

                anchors.fill: parent

                vertexShader: "
                    attribute highp vec4 qt_Vertex;
                    attribute highp vec2 qt_MultiTexCoord0;
                    uniform highp mat4 qt_Matrix;
                    uniform highp float xCenter;
                    uniform highp float xSize;
                    uniform highp float yCenter;
                    uniform highp float ySize;
                    uniform highp float scaleFactor;
                    varying highp vec2 qt_TexCoord0;
                    varying highp vec2 qt_TexCoord1;
                    void main() {
                        qt_TexCoord0.x = xCenter - xSize / (2. * scaleFactor) + xSize * qt_MultiTexCoord0.x / scaleFactor;
                        qt_TexCoord0.y = yCenter - ySize / (2. * scaleFactor) + ySize * qt_MultiTexCoord0.y / scaleFactor;
                        qt_TexCoord1 = qt_MultiTexCoord0;
                        gl_Position = qt_Matrix * qt_Vertex;
                    }
                "

                fragmentShader: "
                    varying highp vec2 qt_TexCoord0;
                    varying highp vec2 qt_TexCoord1;
                    uniform lowp sampler2D source;
                    uniform lowp sampler2D mask;
                    uniform lowp sampler2D glass;
                    void main() {
                        lowp float mask = texture2D(mask, qt_TexCoord1).a;
                        lowp vec4 glass = texture2D(glass, qt_TexCoord1);
                        lowp vec4 color = texture2D(source, qt_TexCoord0);
                        gl_FragColor = mix(glass * glass.a, color * mask, mask);
                    }
                "
            }
        }
    }
}
