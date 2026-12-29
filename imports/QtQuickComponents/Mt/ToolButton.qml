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
    \qmlclass ToolButton
    \inherits Button
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \since 1.0

    \brief A push-button typically used within a ToolBar, enabling quick
    access to a function.

    ToolButton provides a different style of appearance compared to a normal
    Button or a ToolIcon. It can be used inside a ToolBarLayout, inside a
    ButtonRow that is itself inside a ToolBarLayout, or inside a ToolButtonRow.

    It is recommended that you use ToolButton for a button inside a ToolBar and
    \l Button for a button outside a ToolBar. \l Button may be shown incorrectly if it
    is placed inside a ToolBar. It may be too tall, for example.

    Note: The ToolBarLayout will override the height and width of
    contained ToolButton children. Therefore you should not attempt to define
    the size or implicit size of a ToolButton.

    For more information on how to use ToolButton within a ToolBar, see the
    ToolBar documentation. It also provides also various use cases.

    \sa ToolBar, ToolBarLayout, ButtonRow
*/

Button {
    id: toolButton

    /*!
        \internal
        Platform-specific property to define the style of the icon. Default
        value is \l{ToolButtonStyle}.  Note this property is not cross-platform.
    */
    property ToolButtonStyle style: ToolButtonStyle {}
    /*! \internal */
    property alias platformStyle: toolButton.style // deprecated (use "style" property)

    implicitWidth: style.buttonWidthSmall
    implicitHeight: style.buttonHeight

    DebugRect{objectName: "toolbutton_MouseArea"}
}
