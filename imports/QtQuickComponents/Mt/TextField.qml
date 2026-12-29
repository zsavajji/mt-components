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
import "private"            // TextAutoScroller, TextMouseArea


/*!
    \qmlclass TextField
    \inherits FocusScope
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup text-input
    \since 1.0
    \brief
    Provides a component for editing and displaying a single line of text.

    The TextField component displays a single line of editable text. It
    extends \l {http://doc.qt.nokia.com/latest/qml-textinput.html}{TextInput}
    to implement the platform style look-and-feel.

    Input constraints can be placed on a TextField item (for example, through a
    validator or inputMask), and setting echoMode to an appropriate value enables
    TextInput to be used for a password input field.

    TextField implements horizontal scrolling. Content can be scrolled
    within the component if the content does not fit to components width.
    Scrolling can be performed by panning or flicking, and scrolling also
    happens automatically when typing text or moving the cursor or selection
    handles.

    The clipboard support is provided by the \l cut(), \l copy(), and \l paste()
    functions.

    \section1 TextField Selection

    Text selection is started either by double-tapping (select word) or by
    triple-tapping (select all). After the selection is visible it can be
    resized by dragging the selection handles. A magnifier is displayed while
    the selection is being resized.

    \section1 Touch Interaction

    This table summarizes the touch interactions for a normal (non-read-only)
    TextField.

    Tapping outside the component area causes the TextField to lose focus
    and the virtual keyboard to close.

    \table
    \header
        \o Action
        \o On Text
        \o On the Cursor / Cursor Handle
        \o On Selected Text
        \o On Selection Handle
    \row
        \o Tap
        \o Places the cursor, and opens virtual keyboard.
        \o Opens virtual keyboard.
        \o Deselects the current selection, places the cursor, and opens virtual
        keyboard.
        \o Deselects the current selection, places the cursor at the touched
        position, and opens virtual keyboard.
    \row
        \o Double-tap
        \o Selects the word, displays the selection handles on both sides, and
        shows the context menu (Copy / Cut / Paste).
        \o Selects the word, displays the selection handles on both sides, and
        shows the context menu (Copy / Cut / Paste).
        \o Selects the word, displays the selection handles on both sides, and
        shows the context menu (Copy / Cut / Paste).
        \o Selects the word, displays the selection handles on both sides, and
        shows the context menu (Copy / Cut / Paste).
    \row
        \o Triple-tap
        \o Selects all and shows the context menu (Copy / Cut / Paste).
        \o Selects all and shows the context menu (Copy / Cut / Paste).
        \o Selects all and shows the context menu (Copy / Cut / Paste).
        \o Selects all and shows the context menu (Copy / Cut / Paste).
    \row
        \o Tap and Hold
        \o Places the cursor and displays the magnifier.
        \o Displays the magnifier.
        \o Deselects the current selection, dismisses the context menu, places
        the cursor to the touched point, and displays the magnifier.
        \o Dismisses the context menu and displays the magnifier
    \row
        \o Release After Tap and Hold
        \o Shows the context menu (Paste).
        \o Dismisses the magnifier and shows the context menu (Paste).
        \o Shows the context menu (Paste).
        \o Dismisses the magnifier and shows the context menu (Copy / Cut /
        Paste).
    \row
        \o Drag
        \o Pans the text.
        \o Moves the cursor, with the magnifier displayed above.
        \o Pans the text.
        \o Dismisses the context menu and changes the selection
        character-by-character, with the magnifier displayed above.

    \row
        \o Release After Drag
        \o -
        \o Dismisses the magnifier and shows the context menu (Paste).
        \o -
        \o Dismisses the magnifier and shows the context menu (Copy / Cut /
        Paste).

    \endtable

    \section1 Read-Only Touch Interaction

    This table summarizes the touch interactions for a read-only TextField.

    \table
    \header
        \o Action
        \o On Text
        \o On Selected Text
        \o On Selection Handle
    \row
        \o Tap
        \o -
        \o Deselects the current selection.
        \o Deselects the current selection.
    \row
        \o Double-tap
        \o Selects the word, displays the selection handles on both sides and
        shows the context menu (Copy).
        \o Selects the word, displays the selection handles on both sides and
        shows the context menu (Copy).
        \o Selects the word, displays the selection handles on both sides and
        shows the context menu (Copy).
    \row
        \o Triple-tap
        \o Selects all and shows the context menu (Copy).
        \o Selects all and shows the context menu (Copy).
        \o Selects all and shows the context menu (Copy).
    \row
        \o Tap and Hold
        \o -
        \o Deselects the current selection.
        \o Dismisses the context menu and displays the magnifier.
    \row
        \o Release After Tap and Hold
        \o -
        \o -
        \o Dismisses the magnifier and shows the context menu (Copy).
    \row
        \o Drag
        \o Pans the text.
        \o Pans the text.
        \o Dismisses the context menu and changes the selection character-by-character,
        with the magnifier displayed above.
    \row
        \o Release After Drag
        \o -
        \o -
        \o Dismisses the magnifier and shows the context menu (Copy).
    \endtable

    \section2 Implicit Size Behaviour

    TextField's implicit height depends on the font size. Implicit width is fixed.

*/
FocusScope {
    id: root

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::TextField::text

        The text to display.
    */
    property alias text: textInput.text

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::TextField::placeholderText

        Text that appears if there is no content on the component.
    */
    property alias placeholderText: prompt.text

    /*!
        \qmlproperty Qt::InputMethodHints QtQuickComponents.Mt1.0::TextField::inputMethodHints

        Sets the current input method hints.
    */
    property alias inputMethodHints: textInput.inputMethodHints

    /*!
        \qmlproperty Font QtQuickComponents.Mt1.0::TextField::font

        Font properties for the editor.
    */
    property alias font: textInput.font

    /*!
        \qmlproperty int QtQuickComponents.Mt1.0::TextField::cursorPosition

        The position of the cursor in the editor.
    */
    property alias cursorPosition: textInput.cursorPosition

    /*!
        \qmlproperty bool QtQuickComponents.Mt1.0::TextField::viewAutoScroll

        This property indicates if the view should autoscroll so that the
        cursor is always visible when the virtual keyboard opens.
    */
    property alias viewAutoScroll: autoScroller.viewAutoScroll

    /*!
        \qmlproperty int QtQuickComponents.Mt1.0::TextField::maximumLength

        The maximum number of characters the editor will
        accept.
    */
    property alias maximumLength: textInput.maximumLength

    /*!
        \qmlproperty bool QtQuickComponents.Mt1.0::TextField::readOnly

        property default is false

        Whether the user can interact with the component. If this property
        is set to true the text cannot be edited by user interaction.
    */
    property alias readOnly: textInput.readOnly

    /*!
        \qmlproperty bool QtQuickComponents.Mt1.0::TextField::acceptableInput

        This property is always true unless a validator or input mask has been set. If a validator
        or input mask has been set, this property will only be true if the current text is acceptable
        to the validator or input mask as a final string (not as an intermediate string).
    */
    property alias acceptableInput: textInput.acceptableInput

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::TextField::inputMask

        Allows you to set an input mask on the editor, restricting the allowable text inputs.
        See QLineEdit::inputMask for further details, as the exact same mask strings are used by TextField.
    */
    property alias inputMask: textInput.inputMask

    /*!
        \qmlproperty QValidator QtQuickComponents.Mt1.0::TextField::validator

        Allows you to set a validator on the TextField. When a validator is set the TextField will only accept
        input which leaves the text property in an acceptable or intermediate state. The accepted signal will
        only be sent if the text is in an acceptable state when enter is pressed.

        Currently supported validators are IntValidator, DoubleValidator and RegExpValidator.
    */
    // ### TODO: Need to verify the functionality against the documentation
    property alias validator: textInput.validator

    /*!
        \qmlproperty enumeration QtQuickComponents.Mt1.0::TextField::echoMode

        Specifies how the text should be displayed in the TextField.
        \list
        \o \c TextInput.Normal - Displays the text as it is. (Default)
        \o \c TextInput.Password - Displays asterixes instead of characters.
        \o \c TextInput.NoEcho - Displays nothing.
        \o \c TextInput.PasswordEchoOnEdit - Displays all but the current character as asterixes.
        \endlist
    */
    property alias echoMode: textInput.echoMode // ### TODO: declare own enum { Normal, Password }

    /*!
        Allows you to show error highlight for the TextField.

        Usage for mandatory field:
        \qml
        TextField {
            //...
            errorHighlight: !acceptableInput
            validator: IntValidator { bottom: 1000; top: 2000 }
        }
        \endqml

        Usage for optional field:
        \qml
        TextField {
            errorHighlight: text ? !acceptableInput : false
            //...
        }
        \endqml
    */
    property bool errorHighlight: !acceptableInput

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::TextField::selectedText

        This read-only property provides the text currently selected in the editor.
    */
    property alias selectedText: textInput.selectedText

    /*!
        \qmlproperty int QtQuickComponents.Mt1.0::TextField::selectionStart

        The cursor position before the first character in the current selection.
    */
    property alias selectionStart: textInput.selectionStart

    /*!
        \qmlproperty int QtQuickComponents.Mt1.0::TextField::selectionEnd

        The cursor position after the last character in the current selection.
    */
    property alias selectionEnd: textInput.selectionEnd

    /*!
        Signals that triggers if the text is accepted.
    */
    // ### TODO: Need to verify the functionality against the documentation
    // (see the validator property documentation above)
    signal accepted

    /*!
        Copy selected text to the clipboard.
    */
    function copy() {
        textInput.copy()
    }

    /*!
        Paste text from the clipboard at the current cursor
        position.
    */
    function paste() {
        textInput.paste()
    }

    /*!
        Remove selected text and copy it to the clipboard.
    */
    function cut() {
        textInput.cut()
    }

    /*!
        Select the text between position \a start and \a end.
    */
    function select(start, end) {
        textInput.select(start, end)
    }

    /*!
        Select all text.
    */
    function selectAll() {
        textInput.selectAll()
    }

    /*!
        Select the word under the cursor.
    */
    function selectWord() {
        textInput.selectWord()
    }

    /*!
        Returns the text position closest to pixel position (\a x, \a y).

        Position 0 is before the first character, position 1 is after the first
        character but before the second, and so on until position text.length,
        which is after all characters.
    */
    function positionAt(x) {
        var p = mapToItem(textInput, x, 0)
        return textInput.positionAt(p.x)
    }

    /*!
        Returns the rectangle at the given position \a pos in the text. The x, y,
        and height properties correspond to the cursor that would describe that position.
    */
    function positionToRectangle(pos) {
        var rect = textInput.positionToRectangle(pos)
        var point = mapFromItem(textInput, rect.x, rect.y)
        rect.x = point.x
        rect.y = point.y
        return rect
    }

    /*!
        Force active focus on the item. This method sets focus on
        the item and makes sure that all the focus scopes higher
        in the object hierarchy are also given focus.
    */
    function forceActiveFocus() {
        textInput.forceActiveFocus()
    }

    /*!
        Closes a software input panel like a virtual keyboard
        shown on the screen, useful for customizing when you want
        the input keyboard to be shown and hidden in your
        application.
    */
    function closeSoftwareInputPanel() {
        Qt.inputMethod.hide()
    }

    /*!
        Opens software input panels like virtual keyboards for
        typing, useful for customizing when you want the input
        keyboard to be shown and hidden in your application.
    */
    function openSoftwareInputPanel() {
        Qt.inputMethod.show()
    }


    /********************** PRIVATE *************************/
    /*!
        \qmlproperty Item TextField::platformSipAttributes
        \internal

        By default all attributes are disabled.

        Use this property to set software input panel attributes.

        This property should be set to an instance of SipAttributes, which can be used to e.g. highlight or disable the action key.
    */
    property Item platformSipAttributes // deprecated
    /*! \internal */
    onPlatformSipAttributesChanged: {
        console.log("TextField.platformSipAttributes is deprecated! Use InputPanelAttributes instead.")
    }

    /*!
        \qmlproperty Item QtQuickComponents.Mt1.0::TextField::platformStyle
        \internal

        Element holding the platform specific styling.
    */
    property TextFieldStyle style: TextFieldStyle {}
    /*! \internal */
    property alias platformStyle: root.style // deprecated (use "style" property)

    /*! \internal */
    property bool __expanding: true // Layout hint used but ToolBarLayout
    /*! \internal */
    property alias __textInput: textInput

    implicitWidth: style.defaultWidth
    implicitHeight: textInput.height + 2 * internal.verticalMargin

    BorderImage {
        id: background
        source: errorHighlight ?
            style.backgroundError :
            !enabled ?
                style.backgroundDisabled :
                (textInput.activeFocus && !readOnly) ?
                    style.backgroundFocused :
                    style.background

        anchors.fill: parent
        border {
            left: style.backgroundCornerMargin
            top: style.backgroundCornerMargin
            right: style.backgroundCornerMargin
            bottom: style.backgroundCornerMargin
        }
    }

    QtObject {
        id: internal
        property int verticalMargin: 7
        // clip at least 2 pixels to avoid drawing on borders
        property int leftClipMargin: Math.max(2, style.paddingLeft)
        property int rightClipMargin: Math.max(2, style.paddingRight)
        // leave at least 2 pixels for the text handle, but make
        // sure total margin (clip + text) is at least 11 pixels
        property int leftTextMargin: Math.max(2, 11 - leftClipMargin)
        property int rightTextMargin: Math.max(2, 11 - rightClipMargin)
    }

    Item {
        id: clippingItem

        anchors {
            fill: parent
            leftMargin: internal.leftClipMargin
            rightMargin: internal.rightClipMargin
        }
        clip: true

        Text {
            id: prompt

            anchors {
                fill: parent
                leftMargin: internal.leftTextMargin
                rightMargin: internal.rightTextMargin
                topMargin: internal.verticalMargin
                bottomMargin: internal.verticalMargin
            }

            font: textInput.font
            color: enabled ? root.style.promptTextColor : root.style.disabledTextColor
            elide: Text.ElideRight
            opacity: textInput.cursorPosition == 0 && !textInput.text.length && !textInput.inputMethodComposing ? 1.0 : 0.0

            Behavior on opacity {
                NumberAnimation { duration: 70 }
            }
        }

        Flickable {
            id: flickable

            anchors {
                fill: parent
                leftMargin: internal.leftTextMargin
                rightMargin: internal.rightTextMargin
                topMargin: internal.verticalMargin
                bottomMargin: internal.verticalMargin
            }

            contentWidth: textInput.width
            contentHeight: textInput.height
            boundsBehavior: Flickable.DragOverBounds

            TextInput {
                id: textInput
                objectName: "textInput"

                width: Math.max(flickable.width, implicitWidth)

                passwordCharacter: "\u2022"
                font { family: style.textFontFamily; pixelSize: style.textFontPixelSize }
                color: enabled ? style.textColor : style.disabledTextColor
                selectedTextColor: style.selectedTextColor
                selectionColor: style.selectionColor
                cursorDelegate: TextCursor {}
                focus: true
                autoScroll: false

                onAccepted: root.accepted()
                onActiveFocusChanged: {
                    if (!activeFocus) {
                        flickable.contentX = 0
                        cursorPosition = 0
                    }
                }

                TextAutoScroller {
                    id: autoScroller
                    editor: textInput
                    viewScrollMarginLeft: style.viewScrollMarginLeft
                    viewScrollMarginRight: style.viewScrollMarginRight
                    viewScrollMarginTop: style.viewScrollMarginTop
                    viewScrollMarginBottom: style.viewScrollMarginBottom
                }

                TextMouseArea {
                    x: -flickable.x
                    y: -flickable.y
                    width: Math.max(clippingItem.width, textInput.width + 2 * flickable.x)
                    height: clippingItem.height
                    editor: textInput
                }
            }
        }
    }

    TextInverseMouseArea {
        anchors.fill: parent
        editor: textInput
    }
}
