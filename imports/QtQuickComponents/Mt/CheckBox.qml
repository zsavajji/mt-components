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
import "Style"
import "private"

/*!
    \qmlclass CheckBox
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup buttons-and-controls
    \brief Component to express a boolean choice.
    \since QtQuickComponents.Mt 1.0

    A check box is a component that can be switched on (checked) or off (unchecked).
    Check boxes are typically used to represent features in an application that can
    be enabled or disabled without affecting others, but different types of behavior
    can be implemented. When a check box is checked or unchecked, it emits the clicked()
    signal.

    The following snippet shows use of CheckBox.

    \qml
    Column {
        CheckBox {
            id: checkBox
            text: "Check box text"
        }
        Label {
            text: checkBox.checked ? "Checked" : "Unchecked"
        }
    }
    \endqml

    The screenshot below illustrates the case where the user has checked the
    check box.

    // Insert image here
*/

Item {
    id: checkbox

    /*!
        \qmlproperty string CheckBox::text

        The text that is shown left of the check box. The default
        is an empty string.
        \deprecated since QtQuickComponents.Mt 1.0.
    */
    property alias text: label.text

    DeprecationWarning {
        target: checkbox
        propertyName: "text"
        value: ""
        message: "CheckBox, RadioButton 'text' property is deprecated. Use ListActionItem instead."
    }

    /*!
        This property holds the current state of the check box. It is true if the
        check box is checked: otherwise, false. A CheckBox is unchecked by default.

        If the button is checked, then \c checked is true. The property is set to
        \c false by default.

        \snippet src/snippets/snippet-button.qml 3
    */
    property alias checked: behavior.checked

    /*! \qmlproperty bool QtQuickComponents.Mt1.0::CheckBox::pressed

        This property is true when the check boxed is pressed down.

        \sa QtQuickComponents.Mt1.0::CheckBox::clicked
    */
    property alias pressed: behavior.pressed

    /*!
       \qmlsignal QtQuickComponents.Mt1.0::CheckBox::onClicked()

        Signal for detecting button clicks. If the button is pressed, released, then
        this signal will be emitted.

        This signal is emitted when the state of the CheckBox changes, i.e.,
        when the user checks or unchecks the check box by clicking on it.

        The signal handler, onClicked(), can bind to state changes or other actions.
    */
    signal clicked

    /********************** PRIVATE *************************/
    /*! \internal */
    property CheckBoxStyle style: CheckBoxStyle {}
    /*! \internal */
    property alias platformStyle: checkbox.style // deprecated (use "style" property)

    implicitWidth: text !== "" ? 320-2*Theme.pageMargin : image.width // TODO: Get actual screen width when available
    implicitHeight: Math.max(image.height, label.height)

    Label {
        id: label
        anchors.left: parent.left
        anchors.right: image.left
        anchors.rightMargin: 15
        anchors.verticalCenter: image.verticalCenter
        text: ""
        elide: checkbox.style.elideMode
    }

    ColorizedImage {
        id: image
        anchors.right: parent.right
        source: {
            if(!enabled) return (checked ? style.backgroundCheckedDisabled : style.backgroundDisabled);
            if(pressed) return style.backgroundPressed;
            if(checked) return style.backgroundChecked;
            return style.background;
        }
    }

    /*! \internal */
    property alias __behavior: behavior
    ButtonBehavior {
        id: behavior
        anchors {
            fill: parent
            topMargin: style.mouseMarginTop; leftMargin: style.mouseMarginLeft
            rightMargin: style.mouseMarginRight; bottomMargin: style.mouseMarginBottom
        }
        checkable: true
        /*! \internal */
        onClicked: checkbox.clicked()
        DebugRect { objectName: "checkbox_ButtonBehavior" }
    }
}
