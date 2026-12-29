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
var functionArray = [];
var activationGroup = undefined;
var processingToggled = false

// called from ActivationGroup's onCompleted
function init(ag) {
    if (activationGroup == undefined)
        activationGroup = ag;
}

// is executed in the scope of the toggled activatable
// is called by the activatable's signal activatedChanged
function toggled() {
    // Avoid reentrancy
    if (processingToggled)
        return;
    processingToggled = true;
    if (activationGroup.currentActivatedItem)
        activationGroup.currentActivatedItem.activated = false;
    activationGroup.lastActivatedItem = activationGroup.currentActivatedItem;
    if (this.activatableItem.activated)
        activationGroup.currentActivatedItem = this.activatableItem;
    else
        activationGroup.currentActivatedItem = null;
    processingToggled = false;
}

function Entry(activatable) {
    this.activatableItem = activatable;
    this.fnToggled = toggled;
}

function addItem(activatable) {
    // If we've already got that, don't create a new Entry for it,
    // and especially, don't connect activatedChanged twice.
    for (var i = 0; i < functionArray.length; i++)
        if (functionArray[i].activatableItem == activatable)
            return;
    var entry = new Entry(activatable);
    if (activatable.activatedChanged != undefined)
        activatable.activatedChanged.connect(entry, entry.fnToggled);
    functionArray.push(entry);
}

function childClicked(child) {
    activationGroup.clicked(child)
}
