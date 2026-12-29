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

var _callback;

var log = function(msg, sender) {
    if (_callback) { _callback(msg, sender); }
}

var attach = function(handler) {
    _callback = handler;
}

function cleanFileName(fn) {
    var fnString = String(fn);
    var idx = fnString.indexOf("Page.qml");
    if (idx === -1)
        idx = fnString.indexOf(".");
    return fnString.substring(0, idx);
}
