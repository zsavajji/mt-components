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
import QtQuick 2.0

import "ActivationGroup.js" as Group

/*!
    \internal

    This is similar in spirit to the ExclusiveGroup, but simpler, and looks
    for an "activated" property rather than "checked".  Thanks to
    Jan-Arve Saether for a prototype button group upon which this is based.

    A child item can be anything which has "property bool activated".
    The ActivationGroup does not manage the child's geometry, it merely
    ensures that only one of the activatable children is activated at a time.
*/
Item {
    id: activationGroup;

    /*! \internal */
    property variant currentActivatedItem: null;
    /*! \internal */
    property variant lastActivatedItem: null;
    /*! \internal */
    signal clicked(variant sender)

    height: childrenRect.height
    width: childrenRect.width

    // TODO does this mean it's impossible for anything added here to be
    // garbage-collected because there is no way to remove it from the Group?
    // Can we use onParentChanged (if parent is not an object) as a notification
    // that the item ought to be removed from the Group too?
    function addItem(child) {
        if (child.activated !== undefined)
            Group.addItem(child);
        if (child.clicked !== undefined)
            // Bind the function in order to
            // take the child's clicked signal and add the required
            // "sender" parameter before re-emitting it
            child.clicked.connect(Group.childClicked.bind(child));
    }

    Component.onCompleted: {
        Group.init(activationGroup);
        for (var i = 0; i < children.length; ++i)
            activationGroup.addItem(children[i]);
    }
}
