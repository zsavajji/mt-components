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
import "../private/ImageProvider.js" as ImageProvider

Style {
    property int minKnobX: 0
    property int maxKnobX: 30

    // Slider
    property string switchOn: ImageProvider.toImageUrl("qgm_switch_on_background_" + themeString)
    property string switchOff: ImageProvider.toImageUrl("qgm_switch_off_background_" + themeString)
    property string switchOnPressed: ImageProvider.toImageUrl("qgm_switch_on_background_pressed_" + themeString)
    property string switchOffPressed: ImageProvider.toImageUrl("qgm_switch_off_background_pressed_" + themeString)
    property string switchOnDisabled: ImageProvider.toImageUrl("qgm_switch_on_background_disabled_" + themeString)
    property string switchOffDisabled: ImageProvider.toImageUrl("qgm_switch_off_background_disabled_" + themeString)

    // Knob
    property string thumbOn: ImageProvider.toImageUrl("qgm_switch_on_thumb_" + themeString)
    property string thumbOff: ImageProvider.toImageUrl("qgm_switch_off_thumb_" + themeString)
    property string thumbOnPressed: ImageProvider.toImageUrl("qgm_switch_on_thumb_pressed_" + themeString)
    property string thumbOffPressed: ImageProvider.toImageUrl("qgm_switch_off_thumb_pressed_" + themeString)
    property string thumbDisabled: ""

    property int elideMode: Text.ElideNone
}
