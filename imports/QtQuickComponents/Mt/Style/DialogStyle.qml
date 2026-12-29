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
    property real leftMargin: 16
    property real rightMargin: 16
    property real topMargin: 10
    property real bottomMargin: 10

    property int contentTopMargin: 18
    property int contentBottomMargin: 24
    property int contentMaxHeight: 215

    // fader properties
    property int fadeInDuration: 250 // ms
    property int fadeOutDuration: 250 // ms

    property int fadeInDelay: 0 // ms
    property int fadeOutDelay: 100 // ms

    property real fadeLevel: 0.9
}
