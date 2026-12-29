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

var _contacts = {}
var _selections = []
var selectionCount = 0



function add(criteria, model) {
    if (!model)
        return;

    var data = {}

    //console.log(JSON.stringify(model))

    data.contactUuid = model.personId // TODO: change this when you can select entry from strictly defined contact, not from person
    data.personId = model.personId

    if (!!model.firstName) data.firstName = model.firstName
    if (!!model.lastName) data.lastName = model.lastName
    if (!!model.photoUrl) data.photoUrl = model.photoUrl

    // TODO: get rid off replicated code
    if (criteria === 'person') {
        if (!!model.primaryPhone) {
            data.phone = {}
            if (!!model.primaryPhone.context) data.phone.context = model.primaryPhone.context
            if (!!model.primaryPhone.value) data.phone.value = model.primaryPhone.value
        }

        if (!!model.primaryEmail) {
            data.email = {}
            if (!!model.primaryEmail.context) data.email.context = model.primaryEmail.context
            if (!!model.primaryEmail.value) data.email.value = model.primaryEmail.value
        }
    }

    if (criteria === "phone" || criteria === "emailOrPhone") {
        if (!!model.primaryPhone) {
            data.phone = {}
            if (!!model.primaryPhone.context) data.phone.context = model.primaryPhone.context
            if (!!model.primaryPhone.value) data.phone.value = model.primaryPhone.value
        }
    }

    if (criteria === "email" || criteria === "emailOrPhone") {
        if (!!model.primaryEmail) {
            data.email = {}
            if (!!model.primaryEmail.context) data.email.context = model.primaryEmail.context
            if (!!model.primaryEmail.value) data.email.value = model.primaryEmail.value
        }
    }

    data.indexInSelectionArray = _selections.length

    _contacts[_key(criteria, model)] = data
    _selections.push(data)
    selectionCount++

    selections = _selections
}

function _key(criteria, model) {
    if (criteria === 'person') {
        return model.personId
    } else if (criteria === "phone") {
        // TODO: return model.contactUuid + model.number
        return model.personId
    } else if (criteria === "email") {
        // TODO: return model.contactUuid + model.email
        return model.personId
    } else if (criteria === "emailOrPhone") {
        // TODO: return model.contactUuid + if (!!model.number) model.number + if (!!model.email) model.email
        return model.personId
    }
}

function remove(criteria, model) {
    var key = _key(criteria, model)
    var entity =  _contacts[key]
    if (entity) {
        var index = entity.indexInSelectionArray
        delete _contacts[key]
        selections.slice(index, 1)
        selectionCount--
    }
}

function removeAll() {
    _contacts = {}
    selections = []
    selectionCount = 0
}

function get(criteria, model) {
    return  _contacts[_key(criteria, model)]
}

