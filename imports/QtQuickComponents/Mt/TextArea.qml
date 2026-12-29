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
import "private/TextAreaHelper.js" as TextAreaHelper
import "private"            // TextAutoScroller, TextMouseArea

/*!
    \qmlclass TextArea
    \since 1.0
    \inherits FocusScope
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup text-input

    \brief
    Provides a component for editing and displaying multiple lines of text.

    The TextArea component displays a multiple lines of editable text. It
    extends \l {http://doc.qt.nokia.com/latest/qml-textedit.html}{TextEdit}
    to implement the platform style look-and-feel.

    TextArea implements vertical scrolling. Content can be scrolled
    within the component if the content does not fit to components height.
    Scrolling can be performed by panning or flicking, and scrolling also
    happens automatically when typing text or moving the cursor or selection
    handles. Scroll bar appears when the content is flicked, or on the focus
    gain if needed.

    The clipboard support is provided by the \l cut(), \l copy(), and \l paste()
    functions.

    \section1 TextArea Selection

    Text selection is started either by double-tapping (select word) or by
    triple-tapping (select all). After the selection is visible it can be
    resized by dragging the selection handles. A magnifier is displayed while
    the selection is being resized.

    \section1 Touch Interaction

    This table summarizes the touch interactions for a normal (non-read-only)
    TextArea.

    Tapping outside the component area causes the TextArea to lose focus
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

    This table summarizes the touch interactions for a read-only TextArea.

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

    TextArea resizes implicitly in vertical direction to accommodate more text.
    TextArea's implicit width is fixed.

*/

FocusScope {
    id: root

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::TextArea::text

        The text to display.
    */
    property alias text: textEdit.text

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::TextArea::placeholderText

        Text that appears if there is no content on the component.
    */
    property alias placeholderText: prompt.text

    /*!
        \qmlproperty Font QtQuickComponents.Mt1.0::TextArea::font

        Font properties for the editor.
    */
    property alias font: textEdit.font

    /*!
        \qmlproperty int QtQuickComponents.Mt1.0::TextArea::cursorPosition

        The position of the cursor in the editor.
    */
    property alias cursorPosition: textEdit.cursorPosition

    /*!
        \qmlproperty bool QtQuickComponents.Mt1.0::TextArea::readOnly

        property default is \c false

        Whether the user can interact with the component. If this property
        is set to true the text cannot be edited by user interaction.
    */
    property alias readOnly: textEdit.readOnly

    /*!
        Allows you to show error highlight for the component.
    */
    property bool errorHighlight: false

    /*!
        \qmlproperty bool QtQuickComponents.Mt1.0::TextArea::viewAutoScroll

        This property indicates if the view should autoscroll so that the
        cursor is always visible when the virtual keyboard opens.
    */
    property alias viewAutoScroll: autoScroller.viewAutoScroll

    /*!
        \qmlproperty enumeration QtQuickComponents.Mt1.0::TextArea::horizontalAlignment

        Sets the horizontal alignment of the text within the editor's width.
        By default, the text is top-left aligned.

        Valid values for horizontalAlignment are:
        \list
            \o \c TextEdit.AlignLeft (default)
            \o \c TextEdit.AlignRight
            \o \c TextEdit.AlignHCenter
        \endlist
    */
    property alias horizontalAlignment: textEdit.horizontalAlignment

    /*!
        \qmlproperty enumeration QtQuickComponents.Mt1.0::TextArea::verticalAlignment

        Sets the vertical alignment of the text within the editor's height.
        By default, the text is top-left aligned.

        Valid values for verticalAlignment are:
        \list
            \o \c TextEdit.AlignTop (default)
            \o \c TextEdit.AlignBottom
            \o \c TextEdit.AlignVCenter
        \endlist
    */
    property alias verticalAlignment: textEdit.verticalAlignment

    /*!
        \qmlproperty string QtQuickComponents.Mt1.0::TextArea::selectedText

        This read-only property provides the text currently selected in the editor.
    */
    property alias selectedText: textEdit.selectedText

    /*!
        \qmlproperty int QtQuickComponents.Mt1.0::TextArea::selectionStart

        The cursor position before the first character in the current selection.
    */
    property alias selectionStart: textEdit.selectionStart

    /*!
        \qmlproperty int QtQuickComponents.Mt1.0::TextArea::selectionEnd

        The cursor position after the last character in the current selection.
    */
    property alias selectionEnd: textEdit.selectionEnd

    /*!
        \qmlproperty enumeration QtQuickComponents.Mt1.0::TextArea::wrapMode

        Set this property to wrap the text to the editor's width.
        \list
        \o \c TextEdit.NoWrap - no wrapping will be performed.
        \o \c TextEdit.WordWrap - wrapping is done on word boundaries only.
        \o \c TextEdit.WrapAnywhere - wrapping is done at any point on a line, even if it occurs in the middle of a word.
        \o \c TextEdit.Wrap - if possible, wrapping occurs at a word boundary; otherwise it will occur at the appropriate point on the line, even in the middle of a word.
        \endlist
    */
    property alias wrapMode: textEdit.wrapMode

    /*!
        \qmlproperty enumeration QtQuickComponents.Mt1.0::TextArea::textFormat

        The way the text property should be displayed.
        \list
        \o TextEdit.AutoText
        \o TextEdit.PlainText
        \o TextEdit.RichText
        \endlist
    */
    property alias textFormat: textEdit.textFormat

    /*!
        \qmlproperty Qt::InputMethodHints QtQuickComponents.Mt1.0::TextArea::inputMethodHints

        Sets the current input method hints.
    */
    property alias inputMethodHints: textEdit.inputMethodHints

    /*!
        Copy the selected text to the clipboard.
    */
    function copy() {
        textEdit.copy()
    }

    /*!
        Paste the text from the clipboard at the current cursor
        position.
    */
    function paste() {
        textEdit.paste()
    }

    /*!
        Cut the selected text and move it to the clipboard.
    */
    function cut() {
        textEdit.cut()
    }

    /*!
        Select the text between position \a start and \a end.
    */
    function select(start, end) {
        textEdit.select(start, end)
    }

    /*!
        Selects all text.
    */
    function selectAll() {
        textEdit.selectAll()
    }

    /*!
        Select the word nearest the cursor position.
    */
    function selectWord() {
        textEdit.selectWord()
    }

    /*!
        Returns the text position closest to pixel position (\a x, \a y).

        Position 0 is before the first character, position 1 is after the
        first character but before the second, and so on until position
        text.length, which is after all characters.
    */
    function positionAt(x, y) {
        var p = mapToItem(textEdit, x, y)
        return textEdit.positionAt(p.x, p.y)
    }

    /*!
        Returns the rectangle at the given position in the text.
        The x, y, and height properties correspond to the cursor that
        would describe that position.
    */
    function positionToRectangle(pos) {
        var rect = textEdit.positionToRectangle(pos)
        var point = mapFromItem(textEdit, rect.x, rect.y)
        rect.x = point.x
        rect.y = point.y
        return rect
    }

    /*!
        Force active focus on the item. This method sets focus on the item and
        makes sure that all the focus scopes higher in the object hierarchy
        are also given focus.
    */
    function forceActiveFocus() {
        textEdit.forceActiveFocus()
    }

    /*!
        Closes a software input panel like a virtual keyboard shown on the
        screen, useful for customizing when you want the input keyboard to
        be shown and hidden in your application.
    */
    function closeSoftwareInputPanel() {
        Qt.inputMethod.hide()
    }

    /*!
        Opens software input panels like virtual keyboards for typing, useful
        for customizing when you want the input keyboard to be shown and
        hidden in your application.
    */
    function openSoftwareInputPanel() {
        Qt.inputMethod.show()
    }

    /********************** PRIVATE *************************/
    /*!
        \internal
        By default all attributes are disabled.
        \qmlproperty Item QtQuickComponents.Mt1.0::TextArea::platformSipAttributes

        Use this property to set software input panel attributes.

        This property should be set to an instance of SipAttributes, which can be used to e.g. highlight or disable the action key.
    */
    property Item platformSipAttributes // deprecated
    /*! \internal */
    onPlatformSipAttributesChanged: {
        console.log("TextArea.platformSipAttributes is deprecated! Use InputPanelAttributes instead.")
    }

    /*!
        \qmlproperty Item QtQuickComponents.Mt1.0::TextArea::platformStyle
        \internal

        Element holding the platform specific styling.
    */
    property TextAreaStyle style: TextAreaStyle {}
    /*! \internal */
    property alias platformStyle: root.style // deprecated (use "style" property)

    /*! \internal */
    property alias __textEdit: textEdit

    implicitWidth: style.defaultWidth
    implicitHeight: textEdit.height + 2 * (internal.verticalClipMargin + internal.verticalTextMargin)

    BorderImage {
        id: background
        source: errorHighlight ?
            style.backgroundError :
            !enabled ?
                style.backgroundDisabled :
                (textEdit.activeFocus && !readOnly) ?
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
        // total vertical margin (clip + text) is 7 pixels
        property int verticalClipMargin: 2
        property int verticalTextMargin: 5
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
            topMargin: internal.verticalClipMargin
            bottomMargin: internal.verticalClipMargin
        }
        clip: true

        Text {
            id: prompt

            anchors {
                fill: parent
                leftMargin: internal.leftTextMargin
                rightMargin: internal.rightTextMargin
                topMargin: internal.verticalTextMargin
                bottomMargin: internal.verticalTextMargin
            }

            font: textEdit.font
            color: enabled ? root.style.promptTextColor : root.style.disabledTextColor
            elide: Text.ElideRight
            opacity: textEdit.cursorPosition == 0 && !textEdit.text.length && !textEdit.inputMethodComposing ? 1.0 : 0.0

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
                topMargin: internal.verticalTextMargin
                bottomMargin: internal.verticalTextMargin
            }

            contentWidth: textEdit.width
            contentHeight: textEdit.height
            boundsBehavior: Flickable.StopAtBounds

            TextEdit {
                id: textEdit
                objectName: "textEdit"

                width: flickable.width

                font { family: style.textFontFamily; pixelSize: style.textFontPixelSize }
                color: enabled ? style.textColor : style.disabledTextColor
                selectedTextColor: style.selectedTextColor
                selectionColor: style.selectionColor
                cursorDelegate: TextCursor {}
                wrapMode: TextEdit.Wrap
                persistentSelection: false
                focus: true

                onActiveFocusChanged: {
                    if (activeFocus) {
                        // this will make the scroll decorator flash on focus gain
                        scrollDecorator.__alwaysShowIndicator = true
                        scrollDecorator.__alwaysShowIndicator = false
                    }
                }

                TextAutoScroller {
                    id: autoScroller
                    editor: textEdit
                    viewScrollMarginLeft: style.viewScrollMarginLeft
                    viewScrollMarginRight: style.viewScrollMarginRight
                    viewScrollMarginTop: style.viewScrollMarginTop
                    viewScrollMarginBottom: style.viewScrollMarginBottom
                }

                TextMouseArea {
                    x: -flickable.x
                    y: -flickable.y
                    width: clippingItem.width
                    height: Math.max(clippingItem.height, textEdit.height + 2 * flickable.y)
                    editor: textEdit
                }
            }
        }
        ScrollDecorator {
            id: scrollDecorator
            flickableItem: flickable
            anchors.rightMargin: -internal.rightTextMargin + 2
        }
    }

    TextInverseMouseArea {
        anchors.fill: parent
        editor: textEdit
    }
}
