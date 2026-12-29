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
import "private/Dialog.js" as Private
import "private"        // Popup

/*!
    \qmlclass Dialog
    \inherits Popup
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup core-and-chrome
    \brief Dialogs are full screen views for giving information and asking for user input.
    \since QtQuickComponents.Mt 1.0

    Dialogs are components for giving information and asking for user input. They are shown on top of the whole screen
    or on top of an item, which is set with the \l Popup::visualParent property. Dialogs consist of three areas:
    \list
    \o \l header (which is typically a textual title and an icon),
    \o \l content (with a set of arbitrary components) and
    \o \l footer (which is typically a row of buttons for accepting or rejecting the dialog).
    \endlist
    If another kind of dialog is needed, just leave the \l header and \l footer properties empty and fill the content area.

    The Dialog class delivers the most flexible way to create dialogs. For easier handling consider using convenienence
    classes like SelectionDialog, QueryDialog, or CommonDialog.

    The visual parent is grayed out (displayed in gray tone) while the dialog is open.
    The root item will be used if the visual parent is not set explicitly.
*/

Popup {
    id: root

    /*!
        \qmlproperty enum QtQuickComponents.Mt1.0::Dialog::status

        This property holds the current status.

        \list
        \o  DialogStatus.Opening - The animation for opening the dialog is running
        \o  DialogStatus.Opened - The dialog has been opened and is visible
        \o  DialogStatus.Closing - The animation for closing the dialog is running
        \o DialogStatus.Closed - The dialog is closed and invisible
        \endlist
    */

    /*!
        \qmlproperty Item QtQuickComponents.Mt1.0::Dialog::header

        The item to be placed in the dialog header area. You can use a \l {http://doc.qt.nokia.com/latest/qml-text.html}{Text}
        component, but also any number of components that are based on \l {http://doc.qt.nokia.com/latest/qml-item.html}{Item}.
        For example, you can use \l {http://doc.qt.nokia.com/latest/qml-text.html}{Text} and \l {http://doc.qt.nokia.com/latest/qml-image.html}{Image} components.
    */
    property alias header: headerItem.children

    /*!
        \qmlproperty Item QtQuickComponents.Mt1.0::Dialog::content

        The item to be placed in the dialog content area. You can use a \l {http://doc.qt.nokia.com/latest/qml-text.html}{Text}
        component, but also any number of components that are based on \l {http://doc.qt.nokia.com/latest/qml-item.html}{Item}.
        For example, you can use \l {http://doc.qt.nokia.com/latest/qml-text.html}{Text} and \l {http://doc.qt.nokia.com/latest/qml-image.html}{Image} components.
    */
    default property alias content: contentItem.data

    /*!
        \qmlproperty Item QtQuickComponents.Mt1.0::Dialog::footer

        The item to be placed in the dialog footer area. You will normally use
        a \l ToolButtonRow or a \l Button component, but you can also use any
        number of components that are based on Item component.
    */
    property alias footer: footerItem.children

    /*!
        This signal is emitted when the user accepts the dialog's request or the accept() method is called.

        \sa rejected
    */
    signal accepted

    /*!
        This signal is emitted when the user rejects the dialog's request or the reject() method is called.

        \sa accepted
    */
    signal rejected

    /*!
        Close the dialog and emit the \l rejected signal.
    */
    function reject() {
        close();
        rejected();
        if (Private.rejectCallback)
            Private.rejectCallback()
        Private.resetCallbacks()
    }

    /*!
        Close the dialog and emit the \l accepted signal.
    */
    function accept() {
        close();
        accepted();
        if (Private.acceptCallback)
            Private.acceptCallback()
        Private.resetCallbacks()
    }

    /*!
        Opens the dialog.
    */
    function open(acceptCallback, rejectCallback)
    {
        Private.acceptCallback = acceptCallback
        Private.rejectCallback = rejectCallback
        __open()
    }

    /*!
        \qmlmethod QtQuickComponents.Mt1.0::Dialog::close()

        Closes the dialog. Neither the \l accepted nor the \l rejected signal is emitted.
    */

    /*!
        This property is provided for convenience. It is an alias to \l header.
    */
    property alias title: headerItem.children

    /*!
        This property is provided for convenience. It is an alias to \l footer.
    */
    property alias buttons: footerItem.children

    /*!
        \qmlproperty Item QtQuickComponents.Mt1.0::Dialog::visualParent

        Whenever a dialog is shown a background area is faded out and the dialog lays itself on top of it.
        Mouse clicks aren't distributed to this background area (i.e. the dialog gets modal). Normally the
        background comprises the whole screen, but sometimes it is desired to just fade out a special part
        of the application. This is for example the case, when the toolbar shouldn't be faded out. The
        visualParent defines which item the dialog will be displayed over.
    */


    /********************** PRIVATE *************************/
    /*! \internal */
    property DialogStyle style: DialogStyle {}
    /*! \internal */
    property alias platformStyle: root.style // deprecated (use "style" property)

    /*! \internal */
    property real __contentMaxHeight: Math.min(style.contentMaxHeight,
        parent.height - headerItem.height - footerItem.height - style.contentTopMargin - style.contentBottomMargin)

    __fadeInDuration:  style.fadeInDuration
    __fadeOutDuration: style.fadeOutDuration
    __fadeInDelay:     style.fadeInDelay
    __fadeOutDelay:    style.fadeOutDelay
    __fadeLevel:       style.fadeLevel

    implicitWidth: screen.width - style.leftMargin - style.rightMargin
    implicitHeight: headerItem.height + contentItem.height + footerItem.height
                    + root.style.contentTopMargin + root.style.contentBottomMargin

    anchors.centerIn: parent

    // this item contains the whole dialog (header + content + footer)
    Item {
        id: background

        anchors.fill: parent

        MouseArea {
            anchors.fill: parent
            onClicked: {}
            onPressed: {}
            onReleased: {}
        }
        DebugRect { color: "transparent" }

        // header
        Item {
            id: headerItem

            height: childrenRect.height
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: contentItem.top

            // animate over bottomMargin (i.e. the distance between the header and content)
            anchors.bottomMargin: root.style.contentTopMargin
        }
        DebugRect { objectName: "dialog_header"; anchors.fill: headerItem }

        // content
        Item {
            id: contentItem

            height: childrenRect.height
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.verticalCenter: background.verticalCenter
            anchors.verticalCenterOffset: (headerItem.height - footerItem.height) / 2 +
                                          (root.style.contentTopMargin - root.style.contentBottomMargin) / 2

            transform: Scale {
                id: contentScale
                xScale: 1.0; yScale: 1.0
                // N9 port: through the parent, whose mapping leaves out this Scale (a binding loop)
                origin.x: contentItem.parent.mapFromItem(root, root.width / 2, root.height / 2).x - contentItem.x
                origin.y: contentItem.parent.mapFromItem(root, root.width / 2, root.height / 2).y - contentItem.y
            }
        }
        DebugRect { objectName: "dialog_content"; anchors.fill: contentItem }

        // footer
        Item {
            id: footerItem

            height: childrenRect.height
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: contentItem.bottom

            // animate over topMargin (i.e. the distance between the footer and content)
            anchors.topMargin: root.style.contentBottomMargin
        }
        DebugRect { objectName: "dialog_footer"; anchors.fill: footerItem }
    }

    /*! \internal */
    onPrivateClicked: reject()

    StateGroup {
        id: stateGroup

        state: "hidden"

        // needed for header and footer animation
        // without resetting the headers's/footer's coordinate system would be translated
        property int __footerSaver: footerItem.y
        property int __headerSaver: headerItem.y

        states: [
            State {
                name: "visible"
                when: status == DialogStatus.Opening || status == DialogStatus.Open
                PropertyChanges {
                    target: background
                    opacity: 1.0
                }
            },
            State {
                name: "hidden"
                when: status == DialogStatus.Closing || status == DialogStatus.Closed
                PropertyChanges {
                    target: background
                    opacity: 0.0
                }
            }
        ]

        transitions: [
            Transition {
                from: "visible"; to: "hidden"
                SequentialAnimation {
                    ScriptAction {script: {
                            __fader().state = "hidden";

                            background.opacity = 1.0;
                            root.opacity = 1.0

                            stateGroup.__footerSaver = footerItem.y
                            stateGroup.__headerSaver = headerItem.y
                            root.status = DialogStatus.Closing;
                        }
                    }

                    // With a 100ms delay the background fades to alpha 0% (500ms, quint ease out).
                    // --> done in the fader

                    PropertyAnimation { target: root; properties: "opacity"; to: 1.0; duration: 0 }
                    PropertyAnimation { target: background; properties: "opacity"; to: 1.0; duration: 0 }

                    // The closing transition starts with the header and both lines dimming to
                    // alpha 0% and moving 100 pixels in Y axis towards the center (125ms,
                    // quint ease in). With no delay the list fades to alpha 0% and scales to
                    // 80% (anchorpoint in the middle of the list, 100ms, quint ease in).
                    ParallelAnimation {
                        PropertyAnimation {target: contentItem; properties: "opacity"; to: 0.0; duration: 100}
                        PropertyAnimation {target: headerItem; properties: "opacity"; to: 0.0; duration: 125}
                        PropertyAnimation {target: contentScale; properties: "xScale,yScale"; to: 0.8; duration: 100; easing.type: Easing.InQuint }
                        PropertyAnimation {target: footerItem; properties: "opacity"; to: 0.0; duration: 125}
                        PropertyAnimation {target: footerItem
                            properties: "anchors.topMargin"
                            from: root.style.contentBottomMargin
                            to: -100
                            duration: 125
                            easing.type: Easing.InQuint
                        }
                        PropertyAnimation {target: headerItem
                            properties: "anchors.bottomMargin"
                            from: root.style.contentTopMargin
                            to: 100
                            duration: 125
                            easing.type: Easing.InQuint
                        }
                    }

                    ScriptAction {script: {
                            // reset footer & header
                            footerItem.y = stateGroup.__footerSaver
                            headerItem.y = stateGroup.__headerSaver
                            // make sure, root isn't visible:
                            background.opacity = 0.0; // N9 port: was "background = 0.0", which throws in Qt 5 and left the dialog Closing
                            root.opacity = 0.0;
                            status = DialogStatus.Closed;
                        }
                    }
                }
            },
            Transition {
                from: "hidden"; to: "visible"
                SequentialAnimation {
                    ScriptAction {script: {
                            __fader().state = "visible";

                            stateGroup.__footerSaver = footerItem.y
                            stateGroup.__headerSaver = headerItem.y

                            root.status = DialogStatus.Opening;
                            // UPPERCASE-UGLY, but necessary to avoid flicker
                            root.opacity = 1.0;
                            headerItem.opacity = 0.0;
                            contentItem.opacity = 0.0;
                            footerItem.opacity = 0.0;
                        }
                    }

                    // The opening transition starts by dimming the background to 90% (250ms,
                    // quint ease in). --> Done inside the fader

                    ParallelAnimation {
                        SequentialAnimation {
                            // a 250ms delay from the beginning
                            PauseAnimation { duration: 250 }
                            // the list scales from 80% to 100% and alpha 0%
                            // to 100% (anchorpoint in the middle of the list, 250ms, expo ease out)
                            ParallelAnimation {
                                PropertyAnimation {target: contentItem; properties: "opacity"; to: 1.0; duration: 250}
                                PropertyAnimation {target: contentScale; properties: "xScale,yScale"; to: 1.0; duration: 250; easing.type: Easing.OutExpo}
                            }
                        }
                        SequentialAnimation {
                            // a 200ms delay from the beginning
                            PauseAnimation { duration: 200 }
                            ParallelAnimation {
                                //the header and both lines come from alpha 0%
                                PropertyAnimation {target: footerItem; properties: "opacity"; to: 1.0; duration: 450; }
                                PropertyAnimation {target: headerItem; properties: "opacity"; to: 1.0; duration: 450; }
                                // and move towards the edges (40 pixels in Y axis
                                // away from their final destination, 450ms, custom ease).
                                PropertyAnimation {target: footerItem; properties: "anchors.topMargin"
                                    from: -40
                                    to: root.style.contentBottomMargin
                                    duration: 450
                                    easing.type: Easing.OutBack
                                }
                                PropertyAnimation {target: headerItem; properties: "anchors.bottomMargin"
                                    from: 40
                                    to: root.style.contentTopMargin
                                    duration: 450
                                    easing.type: Easing.OutBack
                                }
                            }
                        }
                    }

                    ScriptAction {script: {

                            // reset header & footer
                            headerItem.y = stateGroup.__headerSaver
                            footerItem.y = stateGroup.__footerSaver

                            root.status = DialogStatus.Open;
                        }
                    }
                }
            }
        ]
    }
}
