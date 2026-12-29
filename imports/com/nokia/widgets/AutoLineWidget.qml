/****************************************************************************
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
// Autor: Oleksii Serdiuk <oleksii.serdiuk@nokia.com>

import QtQuick 2.0

/*!
    \ingroup widgets
    \inqmlmodule com.nokia.widgets 1.0
    \since 1.0
    \brief Loads correct line widget based on JSON DB object's \c _type field.

    This widget should be used when type of JSON DB object isn't known
    in advance.

    Technically, this widget is a continer that uses
    \l WidgetFactory::getLineWidget() method to autodetect and create
    a widget of needed type. You can refer to
    \l {How Autodetection Works} section in WidgetFactory documentation
    to get more information on autodetection process.

    Please, refer to \l BaseLineWidget documentation for the description
    of properties, signals and methods.
 */

Item {
    id: root

    /*! See \l {BaseLineWidget::} {dataObject} in \l BaseLineWidget. */
    property variant dataObject
    /*! See \l {BaseLineWidget::} {checked} in \l BaseLineWidget. */
    property bool checked: false
    /*! See \l {BaseLineWidget::} {checkable} in \l BaseLineWidget. */
    property bool checkable: false
    /*! See \l {BaseLineWidget::} {progressVisible} in \l BaseLineWidget. */
    property bool progressVisible: false
    /*! See \l {BaseLineWidget::} {progressMin} in \l BaseLineWidget. */
    property real progressMin: 0
    /*! See \l {BaseLineWidget::} {progressMax} in \l BaseLineWidget. */
    property real progressMax: 100
    /*! See \l {BaseLineWidget::} {progress} in \l BaseLineWidget. */
    property real progress: 0
    /*! See \l {BaseLineWidget::} {progressIndeterminate} in \l BaseLineWidget. */
    property bool progressIndeterminate: false
    /*! See \l {BaseLineWidget::} {defaultActionsEnabled} in \l BaseLineWidget. */
    property bool defaultActionsEnabled: true
//    property bool expanded: true

    // Signals that are forwarded
    /*! See \l {BaseLineWidget::} {clicked} in \l BaseLineWidget. */
    signal clicked()
    /* See \l {BaseLineWidget::} {iconClicked} in \l BaseLineWidget. */
    signal iconClicked()
    /* See \l {BaseLineWidget::} {labelClicked} in \l BaseLineWidget. */
    signal labelClicked()
    /*! See \l {BaseLineWidget::} {shortcutClicked} in \l BaseLineWidget. */
    signal shortcutClicked()
    /*! See \l {BaseLineWidget::} {pressAndHold} in \l BaseLineWidget. */
    signal pressAndHold()
    /* See \l {BaseLineWidget::} {iconPressAndHold} in \l BaseLineWidget. */
    signal iconPressAndHold()
    /* See \l {BaseLineWidget::} {labelPressAndHold} in \l BaseLineWidget. */
    signal labelPressAndHold()
    /*! See \l {BaseLineWidget::} {shortcutPressAndHold} in \l BaseLineWidget. */
    signal shortcutPressAndHold()
    /*! See \l {BaseLineWidget::} {toggled} in \l BaseLineWidget. */
    signal toggled(bool checked)
//    signal bucketChanged(bool expanded)

    /*! See \l {BaseLineWidget::} {toggle()} in \l BaseLineWidget. */
    function toggle() {
        __obj.toggle();
    }

    width: parent.width
    height: childrenRect.height

    WidgetFactory { id: widgetFactory }

    // Forwarding the signals
    Connections {
        id: connections
        ignoreUnknownSignals: true

        onClicked: root.clicked()
        onIconClicked: root.iconClicked()
        onLabelClicked: root.labelClicked()
        onShortcutClicked: root.shortcutClicked()
        onPressAndHold: root.pressAndHold()
        onIconPressAndHold: root.iconPressAndHold()
        onLabelPressAndHold: root.labelPressAndHold()
        onShortcutPressAndHold: root.shortcutPressAndHold()
        onToggled: root.toggled(checked)
//        onBucketChanged: root.bucketChanged(expanded)
    }

    // Forwarding properties back and forth by binding them
    Binding { target: __obj; property: "checked"; value: root.checked }
    Binding { target: root; property: "checked"; value: __obj.checked }
    Binding { target: __obj; property: "checkable"; value: root.checkable }
    Binding { target: root; property: "checkable"; value: __obj.checkable }

    // One-way bindings (this values don'd change inside widget)
    Binding { target: __obj; property: "dataObject"; value: root.dataObject }
    Binding { target: __obj; property: "defaultActionsEnabled"; value: root.defaultActionsEnabled }
    Binding { target: __obj; property: "progressVisible"; value: root.progressVisible }
    Binding { target: __obj; property: "progressMin"; value: root.progressMin }
    Binding { target: __obj; property: "progressMax"; value: root.progressMax }
    Binding { target: __obj; property: "progress"; value: root.progress }
    Binding { target: __obj; property: "progressIndeterminate"; value: root.progressIndeterminate }
//    Binding { target: __obj; property: "progress"; value: root.progress }
//    Binding { target: root; property: "progress"; value: __obj.progress }
//    Binding { target: __obj; property: "expanded"; value: root.expanded }
//    Binding { target: root; property: "expanded"; value: __obj.expanded }

    /*!
        \internal

        Holds widget that was autodetected and loaded.

        \warning This property was created for internal use.
     */
    property Item __obj
    Component.onCompleted: {
        __obj = widgetFactory.getLineWidget(root, {
                                                "dataObject": dataObject,
//                                                "checkable": root.checkable,
//                                                "checked": root.checked,
//                                                "progress": progress,
//                                                "defaultActionsEnabled": root.defaultActionsEnabled
//                                                "expanded": root.expanded
                                            });
        if (__obj !== null) {
            connections.target = __obj;
        }
    }
}
