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
import "private/ImageProvider.js" as ImageProvider

/*!
    \qmlclass IconProvider
    \inherits QtObject
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup buttons-and-controls
    \brief used to load icons
    \since QtQuickComponents.Mt 1.0

    TODO: add documentation
*/
QtObject {
    /*!
       \internal
    */
    property string __filePrefix: "qgm_icon_"

    /*!
       Prepend the id string with the file prefix
    */
    function toIconUrl(id) {
        return ImageProvider.toIconUrl(__filePrefix + id)
    }
}
