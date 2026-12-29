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

    BaseLineWidget is not intended to be used in applications directly
    (but it can be). It is intended to be used as a base to create new
    widgets. It provides a common set of functionality needed by
    widgets.

    Basically BaseLineWidget lays out its fields according to the
    toolkit and provides the essential signals and functionality (like
    checkable mode) for implementing your own widgets.

    \chapter Using BaseLineWidget to Create Your Own Widgets

    Creating a widget out of BaseLineWidget is pretty easy. Let's do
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
    base widgets and derive from BaseLineWidget:

    \code
        import com.nokia.widgets.base 1.0

        BaseLineWidget {
        }
    \endcode

    Next, we need to populate \l title, \l subtitle and \l icon
    properties with corresponding fields from our JSON DB object and
    set our \l shortcut. The JSON DB object will always be stored in
    \l dataObject property, so all we have to do is to map
    \l dataObject's fields to corresponding properties.

    \qml
        import com.nokia.widgets.base 1.0

        BaseLineWidget {
            title: dataObject.title
            subtitle: dataObject.description
            icon: dataObject.icon
            shortcut: Qt.resolvedUrl("icons/call.png") // This way we specify to look for an icon relatively to this QML file, not the one that uses it.
        }
    \endqml

    Our widget displays all the necessary data but nothing happens when
    user tries to click it. Now we want to react on user's interactions.
    To implement this we need to handle \l defaultClickAction and
    \l defaultShortcutAction signals.

    \qml
        import com.nokia.widgets.base 1.0

        BaseLineWidget {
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
        This property determines if the line widget has a parent. By default false.

        \sa BaseBucketWidget
     */
    property bool hasParent: false

    /*!
        This property holds the index of the line widget in his parent
        \sa subtitle, text
     */
    property int lineIndex: 0

    /*!
        This property holds the text to be shown in the first line of
        the widget.

        \sa BaseBucketWidget, text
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
        This property holds url path to icon on the left of the widget.

        \sa shortcut
     */
    property alias icon: _icon.source
    /*!
        This property holds url path to icon in widget's shortcut area.

        \sa icon
     */
    property alias shortcut: _shortcut.source

    /*!
        This property holds a space left for a time. This is a string

        \sa time
    */
    property alias time: _time.text

    /*!
        Badge on the icon.

        \note Not implemented yet.

        \warning Naming might change.
     */
    property int badge: 0

    /*!
        This property indicates whether widget is in checkable mode.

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
    property alias checked: checkbox.checked

    /*!
        This property defines whether progress bar inside widget is
        shown. The dafualt is \c false.

        Here is a code snippet that shows how to use progress bar:
        \code
            BaseLineWidget {
                ...
                progressVisible: true
                progressMin: 0
                progressMax: 100
                progress: 42
                ...
            }
        \endcode

        \sa progress, progressMin, progressMax, ProgressBar
     */
    property alias progressVisible: _progress.visible
    /*!
        This is an alias to \l {ProgressBar::} {minimumValue} property
        of the progress bar inside widget.

        \sa ProgressBar::minimumValue
     */
    property alias progressMin: _progress.minimumValue
    /*!
        This is an alias to \l {ProgressBar::} {maximumValue} property
        of the progress bar inside widget.

        \sa ProgressBar::maximumValue
     */
    property alias progressMax: _progress.maximumValue
    /*!
        This is an alias to \l {ProgressBar::} {value} property of the
        progress bar inside widget.

        \sa ProgressBar::value
     */
    property alias progress: _progress.value
    /*!
        This is an alias to \l {ProgressBar::} {indeterminate} property
        of the progress bar inside widget.

        \sa ProgressBar::indeterminate
     */
    property alias progressIndeterminate: _progress.indeterminate

    /*!
        This property holds JSON object to be displayed by the widget.

        Not used by BaseLineWidget itself.
        Ment for use in actual widget implementations.
     */
    property variant dataObject

    /*! This property holds the backgroundImage for the content.

        If empty - no background image occourse
        \Note This is a BorderImage, so be aware of border sizes
        \see BucketLineWidget for decorating more than only one item in common
     */
    property alias background: _background.children

    /* chkramer TODO
       This property holds the real width of the information content inside the baselinewidget
    */
    property int contentWidth: Math.min( labelArea.width, Math.max( _time.paintedWidth , Math.max( _text.paintedWidth, Math.max( _title.paintedWidth, _subtitle.paintedWidth ) ) ) + 2 * 3 )
    property int contentHeight: Math.max( labelArea.childrenRect.height, iconArea.childrenRect.height )
    /*!
        Indicates whether the default actions propvided by the widget
        are executed.

        This property controls whether defaultClickAction and
        defaultShortcutAction signals are fired.

        \sa defaultClickAction, defaultShortcutAction
    */
    property bool defaultActionsEnabled: true

    //    property bool expanded: true

    /*!
        This signal is emitted when user clicks any part of the widget
        except shortcut area.

        \sa pressAndHold, shortcutClicked
     */
    signal clicked()
    onClicked: {
        if (checkable)
            root.toggle();
    }
    signal iconClicked()
    signal labelClicked()
    /*!
        This signal is emitted when user clicks shortcut area of the
        widget if shortcut is set.

        \sa shortcut, shortcutPressAndHold
     */
    signal shortcutClicked()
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
        This signal is fired when user makes long press in shortcut
        area of the widget if shortcut is set. Please, refer to
        \l MouseArea::onPressAndHold documentation to get the length of
        pressing time when it's starts to be considered as long press.

        \sa shortcut, shortcutClicked, MouseArea::onPressAndHold
     */
    signal shortcutPressAndHold()

    /*!
        This signal is fired together with clicked() signal if
        defaultActionsEnabled property is set to \c true.
        It is intended to be used by developers to provide default
        actions for their widgets that can be disabled.

        \sa defaultShortcutAction, defaultActionsEnabled, clicked
     */
    signal defaultClickAction()
    /*!
        This signal is fired together with shortcutClicked() signal if
        defaultActionsEnabled property is set to \c true. It is
        intended to be used by developers to provide default actions
        for their widgets that can be disabled.

        \sa defaultClickAction, defaultActionsEnabled, shortcutClicked
     */
    signal defaultShortcutAction()
    onShortcutClicked: {
        if (defaultActionsEnabled)
            root.defaultShortcutAction();
    }

    /*!
        This signal is fired when widget is in checkable mode and its
        checked state changes.

        \sa toggle(), checked, checkable
     */
    signal toggled(bool checked)
    onCheckedChanged: {
        if (checkable)
            root.toggled(checked);
    }

    /*!
        Toggles checked state of the widget when it's in checkable mode.

        \sa toggled, checked, checkable
     */
    function toggle()
    {
        checked = !checked;
    }

    // Produce clicked() signal on both icon and label click
    onIconClicked: internal.processClick()
    onLabelClicked: internal.processClick()

    // Produce pressAndHold() signal on both icon and label press and hold
    onIconPressAndHold: pressAndHold()
    onLabelPressAndHold: pressAndHold()

    height: {
        var h = labelArea.height + 2 * Theme.paddingMedium;
        if (_progress.visible)
            h += _progress.height + Theme.paddingMedium;
        return h;
    }

    clip: !hasParent

    anchors {
        left: parent.left
        right: parent.right
    }

    MouseArea {
        id: iconArea

        width: _icon.visible ? Theme.minTouchWidth : 0
        height: childrenRect.height
        anchors {
            top: parent.top
            topMargin: 12 +1 // Theme.paddingMedium
            bottomMargin: 12 // Theme.paddingMedium
        }

        Image {
            id: _icon

            visible: ( source != "" )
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

    Item {
        id: _background

        anchors {
            top: parent.top
            bottom: parent.bottom
            left: labelArea.left
            right: labelArea.right
            leftMargin: -6
            rightMargin: 0
        }
        visible: childrenRect.height > 0
    }

    MouseArea {
        id: labelArea

        anchors {
            top: parent.top
            topMargin: hasParent ? 6 : 12 // Theme.paddingMedium
            left: iconArea.right
            rightMargin: shortcutArea.visible ? 0 : 5
            right: {
                if (checkbox.visible)
                    return checkbox.left;
                else if (shortcutArea.visible)
                    return shortcutArea.left;
                else
                    return parent.right;
            }
        }

        height: childrenRect.height

        Label {
            id: _title

            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
                topMargin: visible ? 6 : 0
                leftMargin: 6
                rightMargin: 6
            }
            height: !visible ? 0 : paintedHeight
            visible: text != ""
            elide: Text.ElideRight
            wrapMode: Text.NoWrap
            font {
                pixelSize: Theme.fontSizeMedium
            }

            MouseArea {
                anchors.fill: parent
                onClicked: root.labelClicked()
                onPressAndHold: root.labelPressAndHold()
            }
        }
        Label {
            id: _subtitle

            anchors {
                left: parent.left
                right: parent.right
                top: _title.bottom
                topMargin: ( visible && !_title.visible ) ? 6 : 0
                leftMargin: 6
                rightMargin: 6
            }
            height: !visible ? 0 : paintedHeight
            visible: text != ""
            elide: Text.ElideRight
            wrapMode: Text.NoWrap
            font {
                pixelSize: Theme.fontSizeSmall
            }

            MouseArea {
                anchors.fill: parent
                onClicked: root.labelClicked()
                onPressAndHold: root.labelPressAndHold()
            }
        }
        Label {
            id: _text

            anchors {
                top: _subtitle.bottom
                left: parent.left
                right: parent.right
                rightMargin: 6
                leftMargin: 6
                topMargin: visible ? 3 : 0
            }
            height: !visible ? 0 : paintedHeight
            visible: text != ""
            elide: Text.ElideRight
            wrapMode: Text.WrapAtWordBoundaryOrAnywhere
            font {
                pixelSize: Theme.fontSizeSmall
            }

        }
        Label {
            id: _time

            anchors {
                top: _text.bottom
                topMargin: 12
                left: parent.left
                leftMargin: 6
                right: parent.right
                rightMargin: 6
                bottomMargin: 3
            }
            height: !visible ? 0 : paintedHeight
            visible: text != ""
            elide: Text.ElideRight
            wrapMode: Text.NoWrap
            font {
                pixelSize: Theme.fontSizeSmall
            }
        }
    }

    ProgressBar {
        id: _progress

        minimumValue: 0
        maximumValue: 100
        value: 0

        visible: false
        anchors {
            top: labelArea.bottom
            topMargin: Theme.paddingMedium
            left: labelArea.left
            right: parent.right
            rightMargin: Theme.paddingMedium
        }
    }

    MouseArea {
        id: shortcutArea

        width: visible ? Theme.minTouchWidth : 0
        height: visible ? Theme.minTouchHeight : 0
        visible: (_shortcut.source != "") && !root.checkable
        enabled: visible
        anchors {
            right: parent.right
            top: parent.top
            topMargin: Theme.paddingMedium
        }

        Image {
            id: _shortcut

            width: Theme.iconSizeMedium
            height: Theme.iconSizeMedium
            fillMode: Image.PreserveAspectFit
            smooth: true

            anchors {
                horizontalCenter: parent.horizontalCenter
                verticalCenter: parent.verticalCenter
            }
        }

        onClicked: root.shortcutClicked()
        onPressAndHold: root.shortcutPressAndHold()
    }

    CheckBox {
        id: checkbox

        text: ""
        width: visible ? Theme.iconSizeMedium : 0
        height: visible ? Theme.iconSizeMedium :0
        visible: root.checkable
        anchors {
            right: parent.right
            rightMargin: 11 // TODO: Replace magic number
            top: parent.top
            topMargin: Theme.paddingMedium + 10 // TODO: Replace magic number
        }
    }

    QtObject {
        id: internal

        function processClick() {
            root.clicked();
            if (!root.checkable && root.defaultActionsEnabled)
                root.defaultClickAction();
        }
    }

}
