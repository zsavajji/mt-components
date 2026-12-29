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

var self = undefined;
var callbacks = undefined;

var allItems = [];
var visibleItems = [];

function create(s, c) {
    self = s;
    callbacks = c;

    if (self)
        self.Component.onCompleted.connect(__initialize);
}

function destroy() {
    __uninitialize();
    if (self) {
        self.childrenChanged.disconnect(__updateAllItems);
        self = undefined;
    }
}

/********************** PRIVATE *************************/

function __initialize() {
    self.childrenChanged.connect(__updateAllItems);
    __updateAllItems();
}

function __uninitialize() {
    var itemRemoved = callbacks["itemRemoved"];
    allItems.forEach(function(item, i) {
        item.visibleChanged.disconnect(__updateVisibleItems);

        if (typeof itemRemoved === "function")
            itemRemoved(item);
    });
    allItems = [];
}

function __updateAllItems() {
    __uninitialize();
    if (self) {
        var itemAdded = callbacks["itemAdded"];
        var length = self.children.length;
        for (var i = 0; i < length; ++i) {
            var item = self.children[i];
            allItems.push(item);
            item.visibleChanged.connect(__updateVisibleItems);

            if (typeof itemAdded === "function")
                itemAdded(item);
        }
    }
    __updateVisibleItems();
}

function __updateVisibleItems() {
    visibleItems = [];
    allItems.forEach(function(item, i) {
        if (item.visible)
            visibleItems.push(item);
    });

    if (typeof callbacks.visibleItemsChanged === "function")
        callbacks.visibleItemsChanged(visibleItems);
}
