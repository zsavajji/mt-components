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


// This component gives a colorized version of
// a BorderImage. It is useful for supporting
// accent colors in the UI. Note that The source
// Image should only contain shades of blue.
// The blue component will then be used to tint
// the image in the accentuated color

Item {
    id: root
    property url source

    property alias colorizeEnabled: effectRoot.colorizeEnabled

    width: theImage.implicitWidth
    height: theImage.implicitHeight

    property alias leftBorder: effectRoot.leftBorder
    property alias topBorder: effectRoot.topBorder
    property alias bottomBorder: effectRoot.bottomBorder
    property alias rightBorder: effectRoot.rightBorder

    property alias color: effectRoot.fillColor

    // deprecation warning
    property alias border: placeholderImageItem.border

    // XXX placeholder for api deprecation period
    BorderImage {
        id: placeholderImageItem
        visible:false

        border {
            onLeftChanged: {
                console.log("[Deprecated] setting border.left is deprecated api! use leftBorder property instead")
                root.leftBorder = border.left
            }
            onRightChanged: {
                console.log("[Deprecated] setting border.right is deprecated api! use rightBorder property instead")
                root.rightBorder = border.right
            }
            onTopChanged: {
                console.log("[Deprecated] setting border.top is deprecated api! use topBorder property instead")
                root.topBorder = border.top
            }
            onBottomChanged: {
                console.log("[Deprecated] setting border.bottom is deprecated api! use bottomBorder property instead")
                root.bottomBorder = border.bottom
            }
        }
    }

    ShaderEffect {
        id: effectRoot

        anchors.fill: parent

        property variant texture: Image { id: theImage; source: root.source; smooth: true }

        property bool colorizeEnabled: true

        property real leftBorder
        property real topBorder
        property real bottomBorder
        property real rightBorder

        property real itemWidth: width
        property real itemHeight: height

        property real textureWidth: theImage.width
        property real textureHeight: theImage.height

        property color fillColor: Theme.accentColor
        mesh: "3x3"

        visible: root.source != ""

        vertexShader: "
        uniform highp mat4 qt_Matrix;
        attribute highp vec4 qt_Vertex;
        attribute highp vec2 qt_MultiTexCoord0;

        uniform highp float leftBorder;
        uniform highp float rightBorder;
        uniform highp float topBorder;
        uniform highp float bottomBorder;
        uniform highp float itemWidth;
        uniform highp float itemHeight;
        uniform highp float textureWidth;
        uniform highp float textureHeight;

        varying highp vec2 qt_TexCoord0;

        void main() {
            vec4 pos = qt_Vertex;
            vec2 tex = qt_MultiTexCoord0;

            if (distance(qt_MultiTexCoord0.x, 0.33) < 0.1) {
                pos.x = leftBorder;
                tex.x = leftBorder / textureWidth;
            } else if (distance(qt_MultiTexCoord0.x, 0.66) < 0.1) {
                pos.x = itemWidth - rightBorder;
                tex.x = (textureWidth - rightBorder) / textureWidth;
            }

            if (distance(qt_MultiTexCoord0.y, 0.33) < 0.1) {
                pos.y = topBorder;
                tex.y = topBorder / textureHeight;
            } else if (distance(qt_MultiTexCoord0.y, 0.66) < 0.1) {
                pos.y = itemHeight - bottomBorder;
                tex.y = (textureHeight - bottomBorder) / textureHeight;
            }

            gl_Position = qt_Matrix * pos;
            qt_TexCoord0 = tex;
        }"

        fragmentShader: colorizeEnabled ? colorizeShader : identityShader

        property string colorizeShader: "
        uniform lowp sampler2D texture;
        varying highp vec2 qt_TexCoord0;
        uniform lowp float qt_Opacity;
        uniform lowp vec4 fillColor;
        void main() {
            lowp vec4 t = texture2D(texture, qt_TexCoord0) * qt_Opacity; // N9 port: GLES needs a precision
            gl_FragColor = vec4(t.g + (t.b - t.g) * fillColor.rgb, t.a);
        }
        "

        property string identityShader: "
        uniform lowp sampler2D texture;
        varying highp vec2 qt_TexCoord0;
        uniform lowp float qt_Opacity;
        uniform lowp vec4 fillColor;
        void main() {
            lowp vec4 t = texture2D(texture, qt_TexCoord0) * qt_Opacity; // N9 port: GLES needs a precision
            gl_FragColor = t;
        }
        "
    }
}

