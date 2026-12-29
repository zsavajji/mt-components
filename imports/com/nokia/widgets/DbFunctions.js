/****************************************************************************
**
** This file contains general functions to handle db access.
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

function loadContactName(jsondb, uuid, callback) {
    jsondb.query('[?_type="com.nokia.mp.contacts.Contact"][?_uuid="' + uuid +'"]', function(result)
                 {
                     if (result.length <= 0)
                         return;
                     callback(result.data[0].name.displayName);
                 }, function(msg, code) {
                     console.debug("loadContactName: JSON DB error:", msg);
                 });
}

function checkSettings(jsondb, identifier, callback) {
    jsondb.query('[?_type = "com.nokia.mp.settings.ApplicationSettings"][?identifier = "'+identifier+'"]',
                 function(result)
                 {
                     if (result.data.length > 0) {
                         //TODO update settings icon when available
                         callback(true);
                     } else {
                         callback(false);
                     }
                 }, function(msg) {
                     console.debug("Application Widget - checkSettings - Error Message: ", msg);
                 });
}
