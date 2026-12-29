/****************************************************************************
**
** Copyright (C) 2011 Nokia Corporation and/or its subsidiary(-ies).
** All rights reserved.
**
** This file is part of the Meltemi project, do not distribute
**
****************************************************************************/

.pragma library

var Small = 1
var Medium = 2
var Large = 3

var splitSizeData = {
    1: [Large],
    2: [Large, Small],
    3: [Large, Small, Small],
    4: [Large, Medium, Small, Small],
    5: [Large, Small, Small, Small, Small],
    6: [Medium, Small, Small, Small, Small, Medium],
    7: [Medium, Small, Small, Small, Small, Small, Small],
    8: [Small, Small, Small, Small, Small, Small, Small, Small]
    }

var getSplitSizes = function(length) {
    return splitSizeData[length]
}
