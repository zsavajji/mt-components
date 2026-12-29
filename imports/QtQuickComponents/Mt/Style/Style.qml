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

QtObject {
    // Settings
    property bool inverted // DEPRECATED
    onInvertedChanged: {
        console.log("WARNING: Style.inverted is deprecated. Use Style.theme (Theme.Light|Theme.Dark) instead.");
        theme = inverted ? Theme.Light : Theme.Dark;
    }

    property int theme: Theme.mode
    // XXX this is deprecated
    property string __themeString: theme == Theme.Light ? "light-" : "dark-"
    // this should be used
    property string themeString: theme == Theme.Light ? "light" : "dark"
}
