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
import "Style"          // ButtonStyle
import "private"        // ButtonBehavior

/*!
    \qmlclass Button
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup buttons-and-controls
    \brief A button component that has basic event handling and text label.
    \since QtQuickComponents.Mt 1.0

    A button is a component that accepts user input and send a click() event for
    the application to handle. The button has resizable properties, event
    handling, and can undergo state changes and transitions.

    Button provides a push button that the user can click. The push
    button is perhaps the most commonly used component in any
    graphical user interface. Push (click) a button to perform some
    action, or to answer a question. Typical buttons are OK, Apply,
    Cancel, Close, Yes, No, and Help.

    A button can contain text and an icon to inform what pressing it
    will accomplish. The text or icon will be centered in the button;
    if both an icon and text are provided, the icon will be placed to
    the left of the text. The maximum supported icon size is 40x40
    pixels, but the preffered size is 32x32 pixels.

    // TODO: Image of a button here....

    It is possible to use different icons for the various states a
    Button can be in.

    \qml
       Button {
           text: "Icon state button"
           iconSource: "assets/icon_" + (pressed ? "pressed" : "normal") + ".png"
       }
    \endqml

    This approach works for all supported states: normal, disabled,
    pressed, selected, selected && disabled

    Button sends the \l clicked signal when the button is
    pushed.

    \qml
        Button {
            // ...
            onClicked: console.log ("The button has been clicked.")
        }
    \endqml

    You can set a Button to be a toggle button by enabling the \c
    checkable property. A toggle button is a button that can be set to
    two states, checked and unchecked. The checked property is true
    when the button is checked. If the toggle button's state is
    checked, its background is highlighted, otherwise it looks the
    same as a button that is not a toggle button. The state is changed
    by clicking the button.

    \section1 Example Usage

    Following is a basic button declaration. The button simply displays
    "Click Me!". The \l clicked handler will assign "Thank You!" when there is
    a \l clicked signal detected.
    \snippet src/snippets/snippet-button-simple.qml 0
*/

Item {
    id: button

    /*! \qmlproperty bool QtQuickComponents.Mt1.0::Button::checked

        If the button is checked, then \c checked is true. The property is set to
        \c false by default.

        Property default is false

        Specify the checked state. It only works if \l Button::checkable is set to \c true

        \snippet src/snippets/snippet-button.qml 3
        \sa Button::checkable
    */
    property alias checked: behavior.checked

    /*! \qmlproperty bool QtQuickComponents.Mt1.0::Button::checkable

        If a button's \c checkable property is set to \c true, then it can have
        two alternative \c checked states, checked or unchecked. If the button is \c checked,
        then \c checked is true. The \c checkable and \l Button::checked properties are set
        to \c false by default.

        \snippet src/snippets/snippet-button.qml 3

        \sa Button::checked
    */
    property alias checkable: behavior.checkable

    /*!
         This property indicates whether the button should be displayed
         in its highlighted state. This is useful for use cases where the preferred button
         should be hinted to the user, as in query dialog for example.
    */
    property bool highlighted: false

    /*!
        \qmlproperty bool QtQuickComponents.Mt1.0::Button::pressed

        (ReadOnly) Is \c true when the button is pressed
        \sa clicked
    */
    property alias pressed: behavior.pressed

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::Button::text

         The text displayed on button. The default is an empty
         string, i.e., no text displayed.
    */
    property alias text: label.text

    /*!
        \qmlproperty url QtQuickComponents.Mt1.0::Button::iconSource

        The path to the icon image to be used. If you want a different icon for the checked state, you can
        write: \code iconSource: (checked) ? "path to icon checked" : "path to normal icon" \endcode
    */
    property alias iconSource: icon.source

    /*!
        \qmlproperty Font QtQuickComponents.Mt1.0::Button::font

        You can override the Button's default font style by setting the
        values of this property, e.g. font.pixelSize = 22.

        \sa {http://doc.qt.nokia.com/qt5-snapshot/qml-qtquick2-text.html}{Text}
    */
    property alias font: label.font

    /*!
        Signal Test for detecting button clicks. If the button is pressed, released, then
        this signal will be emitted.

        The signal handler, \c onClicked(), can bind to state changes or other actions.
    */
    signal clicked


    /********************** PRIVATE *************************/
    /*!
        \internal
        Property for styling the component.
    */
    property ButtonStyle style: ButtonStyle {}
    /*! \internal */
    property alias platformStyle: button.style // deprecated (use "style" property)

    /*! \internal */
    property string __buttonType    // Used in ButtonGroup.js to set the segmented look on the buttons.

    /*!
        \internal
        Read-only. Used in CommonDialog.qml
    */
    property real contentFitWidth: row.contentWidth > style.buttonWidthMedium ? style.buttonWidthLarge :
                                   row.contentWidth > style.buttonWidthSmall ? style.buttonWidthMedium :
                                   style.buttonWidthSmall

    implicitWidth: style.buttonWidthLarge
    implicitHeight: style.buttonHeight

    ColorizedImage {
        id: background
        colorizeEnabled: button.style.colorizeEnabled
        anchors.fill: parent
        anchors.bottomMargin: -1
        leftBorder: button.style.backgroundMarginLeft
        topBorder: button.style.backgroundMarginTop
        rightBorder: button.style.backgroundMarginRight
        bottomBorder: button.style.backgroundMarginBottom
        source: {
            if(!enabled)    return (checked ? button.style.backgroundCheckedDisabled : button.style.backgroundDisabled);
            if(pressed)     return button.style.backgroundPressed;
            if(checked)     return button.style.backgroundChecked;
            if(highlighted) return button.style.backgroundHighlighted;
            return button.style.background;
        }
    }

    Row {
        id: row
        property int offset: button.pressed || button.checked ? 1 : 0
        property int contentWidth: row.implicitWidth + 2 * button.style.contentMargin

        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.horizontalCenterOffset: offset

        spacing: button.style.contentSpacing

        ColorizedImage {
            id: icon

            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: parent.offset - 1

            color: label.color
            visible: source != ""
        }

        Label {
            id: label

            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: parent.offset

            font.family: button.style.fontFamily
            font.weight: button.style.fontWeight
            font.pixelSize: button.style.fontPixelSize
            font.capitalization: button.style.fontCapitalization
            color: {
                if(!enabled) return button.style.textColorDisabled;
                if(pressed) return button.style.textColorPressed;
                if(checked) return button.style.textColorChecked;
                return button.style.textColor;
            }
            visible: text != ""
        }
    }

    /* \internal */
    property alias __behavior: behavior
    ButtonBehavior {
        id: behavior
        anchors.fill: parent
        onClicked: button.clicked()
        DebugRect { objectName: "button_ButtonBehavior" }
    }
}
