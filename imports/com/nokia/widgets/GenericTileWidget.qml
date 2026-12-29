/****************************************************************************
**
** This file defines the generic horisontal widget. Mainly used in lists.
**
** Copyright (C) 2011 Nokia Corporation and/or its subsidiary(-ies).
**
** This material, including documentation and any related
** computer programs, is protected by copyright controlled by
** Nokia Corporation. All rights are reserved. Copying,
** including reproducing, storing, adapting or translating, any
** or all of this material requires the prior written consent of
** Nokia Corporation. This material also contains confidential
** information which may not be disclosed to others without the
** prior written consent of Nokia Corporation.
**
****************************************************************************/
// Author: Oleksii Serdiuk <oleksii.serdiuk@nokia.com>

import "base"

/*!
    \ingroup widgets
    \inqmlmodule com.nokia.widgets 1.0
    \since 1.0
    \brief Generic (fallback) widget that's used when type-specific widget doesn't exist.

    This widget uses \l {BaseTileWidget::} {dataObject} property to fill its fields. The
    \l {BaseTileWidget::} {image} is set to the value of \c iconUrl field
    and the \l {BaseTileWidget::} {title} is set to the value of
    \c displayName field.
 */

BaseTileWidget {
    id: root

    image: dataObject.iconUrl
    title: {
        if (dataObject.displayName !== undefined)
            return dataObject.displayName;
        else if (dataObject._uuid !== undefined)
            return dataObject._uuid;
        else
            return "";
    }
}
