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
function dump(object) {
    __dump(object, "", 0, false, false);
}

function dumpWithProperties(object) {
    __dump(object, "", 0, true, true);
}

// console.log is dumping the file and line number these days, which is nice,
// but for this purpose it's just noise.  It would be better to have a
// basic print() function which does not do that.
function __dump(startingFrom, indent, level, unconditionalDump, propertiesToo) {
    var isVE = startingFrom.objectName == "VerticalExpander";
//        if (isVE)
//            unconditionalDump = true;
    if (!startingFrom.visible && !unconditionalDump)
        return;
    if (propertiesToo) {
        console.log(indent + startingFrom)
        for(var prop in startingFrom)
            console.log("- " + prop + ":" + startingFrom[prop])
    } else {
        console.log(indent + startingFrom +
                    " geom:" + startingFrom.x + "," + startingFrom.y + " " + startingFrom.width + "x" + startingFrom.height +
                    (startingFrom.visible == true ? "" : " (invisible)") +
                    (startingFrom.state == "" ? "" : " state:" + startingFrom.state ) +
                    (startingFrom.hasOwnProperty("activated") ? " activated:" + startingFrom.activated : "") +
                    (startingFrom.hasOwnProperty("text") ? " ---- text:" + startingFrom.text : "")
                    );
        if (isVE)
            console.log("---VE visible " + startingFrom.visible + " cut " +
                startingFrom.cutStart + " -> " + startingFrom.cutEnd);
    }
    if (startingFrom.children)
        for (var i = 0; i < startingFrom.children.length; ++i)
            this.__dump(startingFrom.children[i], indent + "   ", level + 1, unconditionalDump, propertiesToo);
}
