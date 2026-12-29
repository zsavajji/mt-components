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

.pragma library

// Function.bind() is already supported in JavaScript 1.8.5
// so this should not be needed at some point in the future.
if (typeof Function.prototype.bind !== "function")
    Function.prototype.bind = function() {
        var func = this;
        var thisObject = arguments[0];
        var args = Array.prototype.slice.call(arguments, 1);
        return function() {
            return func.apply(thisObject, args);
        };
    };

function extendObject(target, source) {
    for (var p in source)
        target[p] = source[p];
    return target;
};
