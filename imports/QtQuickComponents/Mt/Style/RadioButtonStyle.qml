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

CheckBoxStyle {
    // Override CheckBox's Background images
    background: ImageProvider.toImageUrl("qgm_radiobutton_background_" + themeString)
    backgroundChecked: ImageProvider.toImageUrl("qgm_radiobutton_background_selected_" + themeString)
    backgroundCheckedDisabled: ImageProvider.toImageUrl("qgm_radiobutton_background_selected_disabled_" + themeString)
    backgroundPressed: ImageProvider.toImageUrl("qgm_radiobutton_background_pressed_" + themeString)
    backgroundDisabled: ImageProvider.toImageUrl("qgm_radiobutton_background_disabled_" + themeString)
}
