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
import "shadereffects"

/*!
    \qmlclass QtQuickComponents.Mt::OptionMenu
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation

    A \l{Menu}s which has "rule" images on the top and bottom,
    and slides out from under the Header or above the Toolbar.
    It holds "actions" (\l{MenuItem}s with onTriggered handlers)
    and doesn't do anything special with lastSelectedItem.
*/
Menu {
    id: optionMenu

    // ----------------------------------------------------
    // public API

    /*!
        A \l{ToolIcon} which activates this menu.  If you put the menu
        and the ToolIcon in the \l{Header} though, the Header will
        automatically set this property, so you don't generally need to.
    */
    property ToolIcon activator

    // ----------------------------------------------------
    // reinitialization of existing properties

    /*! \internal */
    style: OptionMenuStyle {}
    /*! \internal */
    itemStyle: OptionMenuItemStyle {}
    height: 0
    width: parent ? parent.width : 0
    activated: false
    __scrollDecorator.anchors.rightMargin: width -
            style.ruleLeftMargin - __scrollDecorator.style.sliderWidth * 2

    // ----------------------------------------------------
    // implementation

    /*! \internal */
    property string __optionMenuType

    /*! \internal */
    property Component __toolIconComponent: Component {
        ToolIcon {
            iconId: "options"
        }
    }

    /*! \internal
        Has this menu been successfully reparented to
        the VerticalExpander's ActivationGroup yet?
    */
    property bool __reparented: false

    /*! \internal
        A convenience reference which is set in reparentIfNecessary
        to avoid the need to find it again later.
    */
    property VerticalExpander __verticalExpander

    SharedProperties {
        id: __applicationProperties
        group: "QtQuickComponents.Mt.Application"
    }

    function reparentIfNecessary() {
        if (__reparented)
            return;
        // Now reparent it to the ActivationGroup within the VerticalExpander's "mouth".
        // __applicationProperties.get("window").verticalExpander.swallow(optionMenu)
        // XXX workaround for single-process model: the ApplicationWindow might be
        // from another app, because there is only one SharedProperties instance
        var appWindow = parent;
        while (appWindow && !appWindow.hasOwnProperty('__applicationWindowType'))
            appWindow = appWindow.parent;
        if (appWindow) {
            appWindow.verticalExpander.swallow(optionMenu)
            __reparented = true;
            __verticalExpander = appWindow.verticalExpander;
        } else {
            console.log("OptionMenu failed to reparent itself to the ApplicationWindow!")
        }
    }

    Component.onCompleted: {
        // At this moment, the OptionMenu's parent is as it was declared:
        // the Header, or the Toolbar.  So we can still insert a ToolIcon.
        if (activator == undefined)
            activator = __toolIconComponent.createObject(parent)
    }

    /*!
      Emitted when \l activator changes, this will also ensure clicking the
      activator will toggle the option menu active state.

      \internal
    */
    onActivatorChanged: {
        if (activator != undefined) {
            activator.clicked.connect(optionMenu.toggleActivated)
            if (activator.checkable != undefined)
                activator.checkable = true;
        }
    }

    /*!
      Emitted when \l activated changes. This will also ensure the internal
      state is correctly set and ensure the activator is checked.

      \internal
    */
    onActivatedChanged: {
        reparentIfNecessary();
        state = (activated ? "activated" : "")
        if (activator != undefined && activator.checked != undefined)
            activator.checked = activated;

        if (activated) {
            var par = optionMenu.activator.parent;
            while (par != undefined && !par.hasOwnProperty("__toolBarType"))
                par = par.parent;
            if (par != undefined) {
                // This menu belongs to a toolbar.
                var toolbar = par;
                var coords = toolbar.mapToItem(__verticalExpander.parent, 0, 0);
                var bottomY = coords.y;
                var item = optionMenu;
                __verticalExpander.cutStart = bottomY;
                __verticalExpander.cutEnd = Qt.binding(function() { return bottomY - item.height })
                // Don't show the bottom rule because there is a toolbar underneath.
                __bottomRule.visible = false;
            } else {
                par = optionMenu.activator.parent;
                while (par != undefined && !par.hasOwnProperty("__headerType"))
                    par = par.parent;
                if (par != undefined) {
                    // This menu belongs to a header.
                    var coords = par.mapToItem(__verticalExpander.parent, 0, par.height);
                    var topY = coords.y;
                    var item = optionMenu;
                    __verticalExpander.cutStart = topY;
                    __verticalExpander.cutEnd = Qt.binding(function() { return topY + item.height })
                }
            }
        }
    }

    states: [
        State {
            name: "activated"
            PropertyChanges {
                target: optionMenu
                height: __flickable.height
                x: 0
                y: 0
            }
        }
    ]

    transitions: [
        Transition {
            to: "activated"
            NumberAnimation {
                property: "height"
                duration: style.fadeOutDuration
                easing.type: Easing.OutBounce
            }
        },
        Transition {
            to: ""
            SequentialAnimation {
                NumberAnimation {
                    property: "height"
                    duration: style.fadeOutDuration
                    easing.type: Easing.OutBounce
                }
                PropertyAction {
                    target: optionMenu
                    property: "activated"
                    value: false
                }
            }
        }
    ]
}
