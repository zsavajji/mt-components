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
import "Style"

/*!
    \qmlclass Label
    \inherits Text
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup buttons-and-controls
    \since QtQuickComponents.Mt 1.0

    \brief The Label component is used to display textual information throughout the UI.

    In addition to QML \l{http://doc.qt.nokia.com/latest/qml-text.html}{Text} features, Label provides platform's default values for
    text's font, color and wrapping. Label is a convenient way to provide textual
    information using platform's default text format, it can be used the same way
    as QML \l{http://doc.qt.nokia.com/latest/qml-text.html}{Text}:

    \qml
    Label {
        text: "This is a Label"
    }
    \endqml

    The following image shows the Label component with default values:

    \image TODO_screenshow_label.png
*/

Text {
    id: root

    /*! \internal */
    property LabelStyle style: LabelStyle {}
    /*! \internal */
    property alias platformStyle: root.style // deprecated (use "style" property)

    font.family: style.fontFamily
    font.pixelSize: style.fontPixelSize
    font.letterSpacing: style.fontLetterSpacing
    font.weight: style.fontWeight

    color: style.textColor

    wrapMode: Text.Wrap
}
