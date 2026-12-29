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

Style {
    id: root

    // ----------------------------------------------------
    // pre-existing properties
    property real leftMargin: 16
    property real rightMargin: 16
    property real topMargin: 52
    property real bottomMargin: 16

    // fader properties
    property int fadeInDuration: 250 // ms
    property int fadeOutDuration: 500 // ms
    property int fadeInDelay: 0 // ms
    property int fadeOutDelay: 100 // ms

    property int pressDelay: 200 // ms

    // ----------------------------------------------------
    // properties introduced for menus in the Header
    property real ruleLeftMargin: 11
    property real ruleRightMargin: 11
    property string topRule
    property string bottomRule
    property int itemHeight: 52
    property int collapsedHeight: 52
    property int maxHeight: 232
    property color activatedBackground: "transparent"
    property color deactivatedBackground: "transparent"
    property color itemTextColor: Theme.accentColor
    property int deactivateAnimationDelay: 0
}
