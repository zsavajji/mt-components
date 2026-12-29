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

MenuItemStyle {

    /*!
        OptionMenu is always right-aligned.
    */
    horizontalAlignment: Text.AlignRight

    /*!
        The menu would otherwise be right-aligned at 11px, but the Savvy
        toolkit specifies 16px.  There seems to be some extra padding
        though.
    */
    rightMargin: 4
}
