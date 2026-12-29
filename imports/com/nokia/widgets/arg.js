/****************************************************************************
**
** Workaround to bring back arg() method for String.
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
// Author: Oleksii Serdiuk <oleksii.serdiuk@nokia.com>

.pragma library

String.prototype.arg = function(str) {
    var k, rx;
    var found = false;
    for (k = 1; k < 10; k++) {
        rx = new RegExp("^(.*[^%])?%" + k + "([^0-9].*)?$", "g");
        if (this.match(rx)) {
            found = true;
            break;
        }
    }
    if (found)
        return this.replace(rx, "$1" + str + "$2").replace("%%" + k, "%" + k);
    else
        return this;
}
