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
import "private"        // HeaderGroup

/*!
    \qmlclass ViewHeader
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \brief A ListView header element to group search, update and page header components.
    \since 1.0

    \deprecated

    The ViewHeader allows filter, options, search and update controls in the
    top of ListView.

    ViewHeader allows creating a Filter menu, Options menu as well as specify a
    search box and update trigger. This allows advanced interaction with list
    data.

    ViewHeader currently only works with a ListView. GridView support will be added
    and Flickable support is a longer-term goal.

    Since ViewHeader is designed to be used in the header property of ListView,
    other elements can not be used in this position.

    Below is a sample usage of the ViewHeader inside a ListView:
    \snippet src/snippets/snippet-view-header.qml 0
*/

Item {
    id: wrapper
    objectName: "wrapper"

    /*!
        \qmlproperty Header QtQuickComponents.Mt1.0::ViewHeader::baseBar

        The bar containing Filter and Options Menu

        See also \l Header
    */
    property alias baseBar: headerGroup.baseBar

    /*!
        \qmlproperty Item QtQuickComponents.Mt1.0::ViewHeader::searchBar

        The item directly above the baseBar.
    */
    property alias searchBar: headerGroup.searchBar

    /*!
        \qmlproperty QtQuickComponents.Mt1.0::ViewHeader::updateBar

        The item directly above the searchBar. Most common use-case is to declare
        a rectangle that shows an indication of search in progress, while calling
        relevant back-end functionality to repopulate the data in the list.
    */
    property alias updateBar: headerGroup.updateBar

    /*!
        \qmlproperty url QtQuickComponents.Mt1.0::ViewHeader::searchActive

        This property will be true when the searchBar is fully exposed.
    */
    property alias searchBarActive: headerGroup.searchBarActive

    /*!
        This property will be true when the updateBar is fully exposed. This allows
        intercepting a request to update some content, and act accordingly.

        \qml
        onUpdateBarActiveChanged: {
            console.log("you can implement handling of update here..");
            updateTimer.restart();
        }
        \endqml
    */
    property alias updateBarActive: headerGroup.updateBarActive


    /********************** PRIVATE *************************/
    /*! \internal */
    property Item view: ListView.view ? ListView.view :
                        GridView.view ? GridView.view : null

    height: headerGroup.baseHeight
    width: view ? view.width : 0

    HeaderGroup {
        id: headerGroup
        y: -updateBarHeight-searchBarHeight
    }

    Connections {
        target: view
        onDraggingChanged: {
            if (view.dragging) {
                wrapper.height = headerGroup.baseHeight + headerGroup.searchBarHeight + headerGroup.updateBarHeight
            } else {
                var searchActive = false
                var updateActive = false
                var top = wrapper.y+wrapper.height
                if (view.contentY <= top-headerGroup.baseHeight-headerGroup.searchBarHeight-headerGroup.updateBarHeight) {
                    wrapper.height = headerGroup.baseHeight + headerGroup.searchBarHeight + headerGroup.updateBarHeight
                    updateActive = true
                    searchActive = true
                } else if (view.contentY <= top-headerGroup.baseHeight-headerGroup.searchBarHeight) {
                    wrapper.height = headerGroup.baseHeight + headerGroup.searchBarHeight
                    searchActive = true
                } else {
                    wrapper.height = headerGroup.baseHeight
                }
                headerGroup.searchBarActive = searchActive
                headerGroup.updateBarActive = updateActive
            }
        }
        onContentYChanged: {
            headerGroup.y = -headerGroup.updateBarHeight-headerGroup.searchBarHeight - Math.min(0, view.contentY+headerGroup.baseHeight)
        }
    }

    /*! \internal */
    function reset() {
        wrapper.height = headerGroup.baseHeight
        headerGroup.reset();
    }

    /*! \internal
        this function reparents the HeaderGroup to Page
    */
    function __reparentHeaderGroup() {
        if (!view)
            return
        var p = view.parent
        while (p) {
            if (p.hasOwnProperty("__isPage")) {
                p.__setHeaderAnchor = false
                p.header = headerGroup
                return;
            } else {
                p = p.parent;
            }
        }
    }

    /*! \internal */
    onViewChanged: __reparentHeaderGroup();
}
