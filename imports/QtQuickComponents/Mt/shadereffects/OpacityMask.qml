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

ShaderEffect {
    property alias maskItem: maskSource.sourceItem
    property alias sourceItem: effectSource.sourceItem
    property variant mask: ShaderEffectSource { id: maskSource }
    property variant source: ShaderEffectSource { id: effectSource; hideSource: true }
    property real sourceOpacity: effectSource.sourceItem.opacity

    fragmentShader: "
        varying highp vec2 qt_TexCoord0;
        uniform highp float qt_Opacity;
        uniform highp float sourceOpacity;
        uniform sampler2D source;
        uniform sampler2D mask;
        void main(void)
        {
            gl_FragColor = texture2D(source, qt_TexCoord0.st) * (texture2D(mask, qt_TexCoord0.st).a) * sourceOpacity * qt_Opacity;
        }
    "
}

