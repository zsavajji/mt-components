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

/// Helper code that is shared between ButtonRow.qml and TabBar.qml.

var self = undefined;
var buttons = [];
var firstVisible = -1;
var lastVisible = -1;
var visibleButtons = 0;
var params = undefined;

// Platform -> Button
function isButton(item) {
    return (item && item.hasOwnProperty("__buttonType"));
}

function hasChecked(item) {
    return (item && item.hasOwnProperty("checked")) || ("checked" in item);
}

function cleanup(destroying) {
    var cleanItem = params["cleanItem"]
    buttons.forEach(function(button, i) {
        if (cleanItem)
            cleanItem(button, destroying)
        if (isButton(button))
            button.visibleChanged.disconnect(buttonVisibleChanged);
    });
    buttons = [];
}

function updateButtons() {
    cleanup(false);

    var checkedButton = null;
    var length = self.children.length;
    for (var i = 0; i < length; i++) {
        var item = self.children[i];
        if (!hasChecked(item))
            continue;
        buttons.push(item);

        item.visibleChanged.connect(buttonVisibleChanged);

        if (typeof params.prepareItem === "function")
            params.prepareItem(item);
    }

    buttonVisibleChanged();
}

function buttonVisibleChanged() {
    visibleButtons = 0;
    firstVisible = -1;
    lastVisible = -1;
    buttons.forEach(function (button, i) {
        if (button.visible) {
            if (firstVisible === -1)
                firstVisible = i;
            lastVisible = i;
            visibleButtons++;
        }
    });

    if (visibleButtons === 0 || typeof params.setPosition !== "function")
        return;

    if (visibleButtons == 1) {
        params.setPosition(buttons[0], "single", 0)
    } else {
        params.setPosition(buttons[firstVisible], "first", firstVisible);
        for (var i = firstVisible + 1; i < lastVisible; i++)
            params.setPosition(buttons[i], "middle", i);
        params.setPosition(buttons[lastVisible], "last", lastVisible);
    }

    resizeChildren();
}

var resizing = false;  // resizeChildren() may trigger reentrant calls

function resizeChildren() {
    if (resizing || visibleButtons === 0)
        return;

    if (typeof params.resizeChildren === "function") {
        resizing = true;
        params.resizeChildren(self);
        resizing = false;
    }
}

function create(s, p) {
    if (!s) {
        console.log("Error creating ButtonGroup: invalid owner.");
        return;
    }
    if (!s.hasOwnProperty("checkedButton")) {
        console.log("Error creating ButtonGroup: owner has no 'checkedButton' property.");
        return;
    }

    self = s;
    params = p;

    updateButtons();
    self.childrenChanged.connect(updateButtons);
    self.widthChanged.connect(resizeChildren);
}

function destroy() {
    if (self) {
        self.childrenChanged.disconnect(updateButtons);
        self.widthChanged.disconnect(resizeChildren);
        self = undefined;
    }
    cleanup(true);
}

