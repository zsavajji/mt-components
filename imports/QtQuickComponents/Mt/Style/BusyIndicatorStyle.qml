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
    property string size: "medium"
    property int period: 1000

    property int numberOfFrames: 10

    property string __suffix: Theme.mode == Theme.Dark ? "inverted" : "" // The spinner frames do not follow the common file naming :(

    property string spinnerFrames: "meegotouch-progress-spinner/spinner"+__suffix
}
