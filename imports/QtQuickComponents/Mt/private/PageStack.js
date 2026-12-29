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

var pageStack = [];

function push(p)
{
    if (!p)
        return
    pageStack.push(p)
    depth++
    return p
}

function pop()
{
    if (pageStack.length === 0)
        return null
    var p = pageStack.pop()
    depth--
    return p
}

function current()
{
    if (pageStack.length === 0)
        return null
    return pageStack[pageStack.length-1]
}
