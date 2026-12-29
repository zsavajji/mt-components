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

var slots = []

function getAvailableSlot(messageHeight, margin)
{
    for (var s=slots.length-1; s>=0; --s)
        if (slots[s] !== 0)
            break
    return s+1
}

function freeSlot(slot)
{
    slots[slot] = 0
}

function getSlotY(slot, messageHeight, margin)
{
    var slotY = margin
    if (slot > 0 && slot <= slots.length)
        slotY += slots[slot-1]
    slots[slot] = slotY + messageHeight
    return slotY
}

