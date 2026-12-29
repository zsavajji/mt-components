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

/*!
    \qmlclass ExclusiveGroup
    \inherits QtObject
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup buttons-and-controls
    \brief An component to exclusively check, or select, all the items it references.
    \since QtQuickComponents.Mt 1.0

    \sa RadioButton
*/

QtObject {
    id: exclusiveGroup

    /*!
      The item in the group which is the currently checked one

      Read-only.
    */
    readonly property alias checkedItem: exclusiveGroup.__checkedItem

    /*!
      Toggle wether exclusivity is managed by this group or not
    */
    property bool enabled: true

    /*!
      Add a checkable item to be managed by this group.
    */
    function addCheckable(item)
    {
        if (item) {
            if (item.checked && !checkedItem)
                __checkedItem = item

            item.checkedChanged.connect(item, __setCheckedItem)
            enabledChanged.connect(item, __reset)
            if (item["exclusiveGroup"] !== undefined)
                item.exclusiveGroupChanged.connect(item, __removeItem)
        }
    }

    /*!
      Remove a checkable item from being managed by this group.
    */
    function removeCheckable(item)
    {
        __removeItem.call(item, true)
    }

    /*! \internal */
    property Item __checkedItem: null

    /*! \internal */
    function __setCheckedItem()
    {
        if (enabled && checkedItem !== this && this.checked) {
            if (checkedItem)
                checkedItem.checked = false
            __checkedItem = this
        }
    }

    /*! \internal */
    function __reset()
    {
        if (enabled)
            this.checked = this === __checkedItem
    }

    /*! \internal */
    function __removeItem()
    {
        // Make difference between 'exclusiveGroupChanged'
        // and 'removeCheckable' calls.
        if (!arguments.length && (this["exclusiveGroup"] === exclusiveGroup))
            return
        if (checkedItem === this)
            exclusiveGroup.__checkedItem = null
        enabledChanged.disconnect(this, __reset)
        this.checkedChanged.disconnect(this, __setCheckedItem)
        // Needs ChangeId I2cdecc984edb76a5fb1417cfdb29ffe6b90b0993 to be
        // integrated to properly disconnect from 'exclusiveGroupChanged'
        if (this["exclusiveGroup"] !== undefined)
            this.exclusiveGroupChanged.disconnect(this, __removeItem)
    }
}
