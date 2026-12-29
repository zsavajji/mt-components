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
    \qmlclass QtQuickComponents.Mt::RadioButton
    \inherits CheckBox
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup buttons-and-controls
    \brief Component to express an exclusive choice among some selected options.
    \since QtQuickComponents.Mt 1.0

    \sa CheckBox, ExclusiveGroup
*/

CheckBox {
    id: radioButton

    /*! \qmlproperty ExclusiveGroup QtQuickComponents.Mt1.0::Button::exclusiveGroup

      The exclusive group to which this RadioButton belongs.
    */
    property ExclusiveGroup exclusiveGroup: null

    style: RadioButtonStyle {}      // overloads CheckBox's style property
    /*! \internal */
    property alias platformStyle: radioButton.style // deprecated (use "style" property)

    /*!
      Emitted when the RadioButton gets an exclusive group assigned. When this
      happens, the RadioButton will add itself to by managed by the
      ExclusiveGroup
    */
    onExclusiveGroupChanged: {
        if (exclusiveGroup)
            exclusiveGroup.addCheckable(radioButton)
    }

    __behavior.clickToUncheck: false
}
