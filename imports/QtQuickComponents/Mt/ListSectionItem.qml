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
import QtQuickComponents.Mt 1.0
import "Style"

/*!
    \qmlclass ListSectionItem
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup list-items
    \since QtQuickComponents.Mt 1.0

    \brief A convinience item to be used as section delegate in ListView.
*/

Item {
    id: listHeader

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::ListSectionItem::text
        Text to be displayed as section header.
    */
    property string text: section !== "undefined" ? section : ""

    /*!
        Platform-specific property to define the style of the \c ListSectionItem.
        Note this property is not cross-platform.
    */
    property ListSectionItemStyle style: ListSectionItemStyle {}
    /*!
        \internal
        \deprecated use the \c style property instead
    */
    property alias platformStyle: listHeader.style // deprecated (use "style" property)

    height: 34
    width: parent.width

    Label {
        id: label
        text: listHeader.text
        font.weight: listHeader.style.weight
        font.pixelSize: listHeader.style.size
        font.capitalization: listHeader.style.capitalization
        anchors.baseline: parent.bottom
        anchors.baselineOffset: -12
        width: parent.width
        elide: Text.ElideRight
        color: listHeader.style.color
    }
}
