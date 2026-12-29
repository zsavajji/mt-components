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

Style {
    id: style
    property int height: 66
    property int width: 320 // baldr.screenSize.width
    property string color: "#1C97FF"

    property int dismissAnimationDuration: 300
    property int maximumNotificationDuration: 5000

    property Image image: Image {
        width: 36
        height: 36
        sourceSize.width: 36
        smooth: true
        anchors.leftMargin: 6
        anchors.topMargin: 8
        fillMode: Image.PreserveAspectFit
    }

    property Text title: Text {
        font.family:"Nokia Pure"
        color:"white"
        text:"Title"
        font.pixelSize: 17
        font.weight:Font.Light
        width: style.width - 78
        height: 26
        elide:Text.ElideRight
        anchors.leftMargin: 6
        verticalAlignment:Text.AlignBottom
        horizontalAlignment:Text.AlignLeft
    }

    property Text text: Text {
        font.family: "Nokia Pure"
        color: "white"
        text: "this is the body of this message"
        font.bold: true
        font.pixelSize: 13
        width: style.width - 78
        elide:Text.ElideRight
        anchors.leftMargin: 6
        horizontalAlignment:Text.AlignLeft
    }
}
