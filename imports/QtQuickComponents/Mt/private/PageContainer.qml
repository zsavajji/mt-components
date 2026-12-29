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

/*! PageContainer is a wrapper (parent) for a Page, or an item found inside the
    page (e.g its ToolBar). Its purpose is to perform animations/transitions on
    container (and as such, the child item) as the page enters, leaves, or
    changes orientation on the screen. PageContainer must always have a PageStack
    as parent, as it will access properties from it.
*/

import QtQuick 2.0
import QtQuickComponents.Mt 1.0

Item {
    id: container

    /* The item that this container animates */
    property Item item: null
    /* The page that "owns" the item this container animates */
    property Item page: null
    /* The PageStack that own this container */
    property Item pageStack: parent

    function startAnimation(animation, immediate, animationType, cleanupWhenFinished)
    {
        cancelCurrentAnimation()
        container.immediate = (immediate === true)
        _animationType = animationType
        _cleanupWhenFinished = cleanupWhenFinished
        if (item)
            item.parent = container

        if (_animationType === _animationTypeEnter) {
            if (immediate !== true)
                setPageStatus(PageStatus.Activating)
                if (item)
                    item.visible = true
            container.visible = true
        } else if (_animationType === _animationTypeExit) {
            if (immediate !== true)
                setPageStatus(PageStatus.Deactivating)
        }

        if (animation.hasOwnProperty("createObject")) {
            _animation = animation.createObject(container, {"target" : container, "container" : container})
        } else {
            _animation = animation
            if (_animation.hasOwnProperty("target"))
                _animation.target = container
            if (_animation.hasOwnProperty("container"))
                _animation.container = container
        }

        _animation.runningChanged.connect(animationFinished)
        _ongoingTransitionCount++
        _animation.start()
        if (immediate === true)
            _animation.complete()
    }

    function setItem(itemOrComponent, properties, index) {
        // Set itemOrComponent as the item this container should animate.
        // Also, we set supplied item properties on the item together
        // with global properties specified for all items in the PageStack:
        unsetItem()
        if (itemOrComponent.hasOwnProperty("createObject")) {
            if (itemOrComponent.status === Component.Error) {
                item = invalidItemReplacement.createObject(container)
                item.text = "Sorry! Could not load: " + itemOrComponent.errorString()
                console.log("ERROR: PageStack: " + item.text)
            } else {
                item = itemOrComponent.createObject(container, _mergedProperties(properties, index))
            }
        } else {
            _originalParent = itemOrComponent.parent
            item = itemOrComponent
            properties = _mergedProperties(properties, index)
            for (var prop in properties) {
                if (item.hasOwnProperty(prop))
                    item[prop] = properties[prop];
            }
        }
    }

    function setItemAsProperty(propertyParent, propertyName, properties, index) {
        // The item to animate is specified as a property inside an item (e.g
        // the toolBar), so that we can listen for, and respond to, changes to it.
        // An importent difference to setItem is that the item we end up with can
        // at times be null, which is valid.
        var itemOrComponent = propertyParent[propertyName]
        if (itemOrComponent)
            setItem(itemOrComponent, properties, index)

        propertyParent[propertyName + "Changed"].connect(function(){
            var item = propertyParent[propertyName]
            if (!item) {
                unsetItem()
            } else {
                setItem(item, properties, index)
                if (index === depth-1) {
                    // This container belongs to the top-most page on
                    // the stack, so we need to update it right away:
                    item.parent = container
                    // Let the item itself take responsibility for
                    // getting into correct state, which would
                    // normally be done through animation scripts:
                    item._onReparentedIntoPageContainerLate()
                    item.visible = container.visible
                }
            }
        })
    }

    /********* ANIMATION API **********/
    // Properties meant for the animations to access (in addition to the
    // public properties of the container), to ease writing them orientation agnostic
    property bool immediate: false
    property string pageX: "x"
    property string pageY: "y"
    function toPageX(x) { return x }
    function toPageY(y) { return y }

    function syncPageWithAnimation(animationString) {
        if (page.hasOwnProperty("syncPageWithAnimation"))
            page.syncPageWithAnimation(animationString, immediate)
    }

    /********* PRIVATE API *********/

    width: parent ? parent.width : 0
    height: parent ? parent.height : 0
    visible: false

    // Toolbar animations use an offset from the bottom so that resizing
    // the stack cannot leave the toolbar at its old screen position.
    property bool isToolBarContainer: false
    property real toolBarOffset: 0
    y: isToolBarContainer ? height + toolBarOffset : 0

    property int _orientation: PageOrientation.LockPortrait
    property Item _originalParent: container
    property variant _animation: null
    property int _animationType: 0
    property bool _cleanupWhenFinished: false

    // The state PageContainer.item is told to be in. Can differ from
    // the effective state if PageStack is hidden, or inside a Tab
    // that is inside a TabsPage that is e.g Inactive:
    property int _requestedStatus: PageStatus.Active

    function _mergedProperties(properties, index)
    {
        var p = {}
        if (properties) {
            for (var prop in properties)
                p[prop] = properties[prop];
        }
        if (globalProperties) {
            for (prop in globalProperties)
                p[prop] = globalProperties[prop];
        }
        p["pageStack"] = root
        p["pageStackIndex"] = index
        return p
    }

    Component {
        id: invalidItemReplacement
        TextArea {
            anchors.fill: parent
            readOnly: true
            Button {
                width: parent.width
                anchors.bottom: parent.bottom
                text: "Back"
                onClicked: pop()
            }
        }
    }

    /********* STATUS HANDLING *********/

    function setPageStatus(status) {
        // PageContainer will change the status of PageContainer.item
        // according to applied animations. But it will keep the status
        // within PageStack.statusLimit, so that we e.g don't tell a page inside
        // a Tab that it is Active, when the TabsPage itself is not:
        if (item === null || !item.hasOwnProperty("status") || item.parent !== container)
            return;
        _requestedStatus = status
        if (visible)
            item.status = Math.min(_requestedStatus, statusLimit)
        else
            item.status = PageStatus.Inactive
    }

    // If statusLimit or visibility changes, we also need
    // to change the status of PageContainer.item:
    onVisibleChanged: setPageStatus(_requestedStatus)
    Connections {
        target: root
        onStatusLimitChanged: setPageStatus(_requestedStatus)
    }

     /********* ANIMATION HANDLING *********/

    function animationFinished()
    {
        if (!_animation || _animation.running)
            return
        if (_animationType === _animationTypeEnter) {
            setPageStatus(PageStatus.Active);
        } else if (_animationType === _animationTypeExit) {
            container.visible = false
            setPageStatus(PageStatus.Inactive);
        }
        cancelCurrentAnimation()
        if (_cleanupWhenFinished === true)
            cleanup()
    }

    function cancelCurrentAnimation()
    {
        if (_animation) {
            _animation.runningChanged.disconnect(animationFinished)
            _animation.stop()
            _animation = null
            _ongoingTransitionCount--;
        }
    }

    /********* CLEANUP *********/

    function unsetItem()
    {
        if (item !== null && item.parent === container) {
            item.visible = false
            setPageStatus(PageStatus.Inactive);
            if (_originalParent !== null && _originalParent !== container) {
                item.parent = _originalParent
                if (item.hasOwnProperty("pageStack"))
                    item.pageStack = null
                if (item.hasOwnProperty("pageStackIndex"))
                    item.pageStackIndex = -1
            }
        }
        item = null
    }

    function cleanup()
    {
        visible = false
        cancelCurrentAnimation()
        unsetItem()
        // Give time-out for now to prevent irregular crash on Mac.
        // We suspect this might happend when the current container
        // animation was canceled:
        destroy(500)
    }
}
