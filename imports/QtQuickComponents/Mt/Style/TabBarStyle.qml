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
    property int preferredWidth: 320

    property int separatorWidth: 1
    property int separatorHeight: 24
    property color separatorColor: theme === Theme.Light ? "#ACACAC" : "#808080"

    property int indicatorWidth: 48
    property int indicatorHeight: 3
    property color indicatorColor: Theme.accentColor
    property int indicatorMoveDuration: 100 // ms
}
