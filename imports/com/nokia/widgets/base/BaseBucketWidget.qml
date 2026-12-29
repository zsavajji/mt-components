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
// Owner: Mariana Isac; Creation date: 20.07.2011
// Autor: Oleksii Serdiuk <oleksii.serdiuk@nokia.com>

import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import QtQuickComponents.Mt.Theme 1.0

/*!
    \ingroup widgets
    \inqmlmodule com.nokia.widgets.base 1.0
    \since 1.0
    \inherits Item
    \brief Base for implementing line widgets for JSON DB objects.

    \chapter General Information

    BaseBucketWidget is not intended to be used in applications directly
    (but it can be). It is intended to be used as a base to create new
    widgets. It provides a common set of functionality needed by
    widgets.

    \chapter Using BaseBucketWidget to Create Your Own Widgets

    Creating a widget out of BaseBucketWidget is pretty easy. Let's do
    this step by step along with the example.

    Let's assume that our JSON DB object looks like this (with some of
    non-essential fields omitted):
    \code
        {
            _uuid: "{17d9882c-e9e3-11e0-8dfc-c73c05ceb165}"
            _type: "com.nokia.mp.examples.Example",
            _owner: "com.nokia.examples.demoapp",
            title: "Example Widget",
            description: "This is an example of widget creation",
            icon: "file:///some/path/to/icon.png"
        }
    \endcode

    Our new widget should display title on its first line, description
    on the second and icon on the left side. When we click a widget it
    should open the application specified in its _owner field and pass
    _uuid as parameter. We will also have a shortcut (shortcut icon is
    \c call.png stored in widget's \c icons folder) clicking on which
    will just open a call application.

    Let's create a QML file first. If you want autodetection to work
    (i.e., AutoLineWidget to load your widget for this object type) you
    need to name it \c ExampleLineWidget.qml and place it into
    \c /opt/mt/imports/com/nokia/widgets folder on the device (don't
    forget to update \c qmldir file as well). Generally, naming rule is
    to take the part of your object type after the last dot and append
    LineWidget to it.

    Now we can start writing the code. First of all, we need to import
    base widgets and derive from BucketLineWidget:

    \code
        import com.nokia.widgets.base 1.0

        BaseBucketWidget {
            content: Rectangle {
                anchors.fill: parent
                color: "blue"
            }
        }
    \endcode

    Next, we need to populate \l title, \l subtitle and \l icon
    properties with corresponding fields from our JSON DB object and
    set our \l shortcut. The JSON DB object will always be stored in
    \l dataObject property, so all we have to do is to map
    \l dataObject's fields to corresponding properties.

    \qml
        import com.nokia.widgets.base 1.0

        BaseBucketWidget {
            title: dataObject.title
            subtitle: dataObject.description
            icon: dataObject.icon
            shortcut: Qt.resolvedUrl("icons/call.png") // This way we specify to look for an icon relatively to this QML file, not the one that uses it.
            content: Rectangle {
                anchors.fill: parent
                color: "blue"
            }
        }
    \endqml

    Our widget displays all the necessary data but nothing happens when
    user tries to click it. Now we want to react on user's interactions.
    To implement this we need to handle \l defaultClickAction and
    \l defaultShortcutAction signals.

    \qml
        import com.nokia.widgets.base 1.0

        BaseBucketWidget {
            title: dataObject.title
            subtitle: dataObject.description
            icon: dataObject.icon
            shortcut: Qt.resolvedUrl("icons/call.png") // This way we specify to look for an icon relatively to this QML file, not the one that uses it.

            onDefaultClickAction: {
                nokia.launch(dataObject._owner, dataObject._uuid);
            }
            onDefaultShortcutAction: {
                nokia.launch("com.nokia.call");
            }

            content: Rectangle {
                anchors.fill: parent
                color: "blue"
            }
        }
    \endqml

    \note Don't use \l clicked and \l shortcutClicked signals to
    implement your default actions. If you use them the users of your
    widgets won't be able to disable or override them.

    That's all folks! Our widget is ready to be used by our or any
    other application to display the contents of our JSON DB object.

 */

Item {
    id: root

    /*!
        This property holds the text to be shown in the first line of
        the widget.

        \sa subtitle, text
     */
    property alias title: _title.text
    /*!
        This property holds the text to be shown in the second line of
        the widget.

        \sa title, text
     */
    property alias subtitle: _subtitle.text
    /*!
        This property holds the text to be shown in the third line of
        the widget.

        \sa title, subtitle
     */
    property alias text: _text.text

    /*!
        This property indicates whether widget is in checkable mode.
        At buckets its by default false, since a bucket does not have
        any checking states. But for reasons of compatibility the property
        stays there.

        In checkable mode widget's default actions are disabled and
        checkmark is shown instead of shortcut.
        The checkmark can be set/unset by clicking anywhere inside the
        widget.

        Checked state of the widget can be obtained from \l checked
        property.

        \sa checked, toggled, toggle()
     */
    property bool checkable: false
    /*!
        This property indicates checked state of the widget.

        \note The \l checkable property has to be set to \c true to use it.

        \sa toggle(), toggled, checkable
     */
    //FIXME: add CheckBox
    //property alias checked: checkbox.checked
    property bool checked: false


    /*!
        This property holds url path to icon on the left of the widget.

        \sa shortcut
     */
    property alias icon: _icon.source

    /*!
        This property holds JSON object to model/list to be displayed by the widget.

        Not used by BucketLineWidget itself.
        Ment for use in actual widget implementations.
     */
    property variant dataObject: undefined

    property alias content: _innerContent.children

    /*!
        Indicates whether the default actions propvided by the widget
        are executed.

        This property controls whether defaultClickAction and
        defaultShortcutAction signals are fired.

        \sa defaultClickAction, defaultShortcutAction
    */
    property bool defaultActionsEnabled: true

    /*!
        This signal is emitted when user clicks any part of the widget
        except shortcut area.

        \sa pressAndHold, shortcutClicked
     */
    signal clicked()
    signal iconClicked()
    signal labelClicked()   
    /*!
        This signal is fired when user makes long press in any part of
        the widget except shortcut area. Please, refer to
        \l MouseArea::onPressAndHold documentation to get the length of
        pressing time when it's starts to be considered as long press.

        \sa clicked, shortcutPressAndHold, MouseArea::onPressAndHold
     */
    signal pressAndHold()
    signal iconPressAndHold()
    signal labelPressAndHold()

    /*!
        This signal is fired together with clicked() signal if
        defaultActionsEnabled property is set to \c true.
        It is intended to be used by developers to provide default
        actions for their widgets that can be disabled.

        \sa defaultShortcutAction, defaultActionsEnabled, clicked
     */
    signal defaultClickAction()
    onClicked: {
        if (defaultActionsEnabled)
            root.defaultClickAction();
    }

    // Produce clicked() signal on both icon and label click
    onIconClicked: clicked()
    onLabelClicked: clicked()
    // Produce pressAndHold() signal on both icon and label press and hold
    onIconPressAndHold: pressAndHold()
    onLabelPressAndHold: pressAndHold()

    height: {
        var h = _contentArea.height + 2 * 12; // Theme.paddingMedium
        return h;
    }
    clip: true
    anchors {
        left: parent.left
        right: parent.right
    }

    MouseArea {
        id: iconArea

        width: Theme.minTouchWidth
        anchors {
            top: parent.top
            topMargin: 12 // Theme.paddingMedium
            bottom: parent.bottom
            bottomMargin: 12 // Theme.paddingMedium
        }

        Image {
            id: _icon

            width: Theme.iconSizeMedium
            height: Theme.iconSizeMedium
            anchors {
                top: parent.top
                horizontalCenter: parent.horizontalCenter
            }
        }

        onClicked: root.iconClicked()
        onPressAndHold: root.iconPressAndHold()
    }

    MouseArea {
        id: _contentArea

        anchors {
            top: parent.top
            topMargin: 12 // Theme.paddingMedium
            left: iconArea.right
            right: parent.right;
        }

        height: childrenRect.height

        Label {
            id: _title

            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
                leftMargin: 3
                rightMargin: 3
            }
            height: !visible ? 0 : paintedHeight
            elide: Text.ElideRight
            wrapMode: Text.NoWrap
            visible: text != ""
            font {
                pixelSize: Theme.fontSizeMedium
            }
        }
        Label {
            id: _subtitle

            anchors {
                left: parent.left
                right: parent.right
                top: _title.bottom
                leftMargin: 3
                rightMargin: 3
            }
            height: !visible ? 0 : paintedHeight
            elide: Text.ElideRight
            wrapMode: Text.NoWrap
            visible: text != ""
            font {
                pixelSize: Theme.fontSizeSmall
            }
        }

        Item  {

            id: _innerContent

            height: _innerContent.childrenRect.height

            anchors {
                top: _subtitle.bottom
                left: parent.left
                right: parent.right
            }
        }

        Label {
            id: _text
            anchors {
                top: _innerContent.bottom
                left: parent.left
                leftMargin: 3
                right: parent.right
                rightMargin: 3
            }

            height: !visible ? 0 : paintedHeight
            elide: Text.ElideRight
            wrapMode: Text.WrapAtWordBoundaryOrAnywhere
            maximumLineCount: 15
            visible: text != ""
            font {
                pixelSize: Theme.fontSizeSmall
            }
        }

        onClicked: root.labelClicked()
        onPressAndHold: root.labelPressAndHold()
    }
}


