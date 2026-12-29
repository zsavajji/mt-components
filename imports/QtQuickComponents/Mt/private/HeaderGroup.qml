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

Item {
    id: bars
    objectName: "bars"

    property Item baseBar
    property Item searchBar
    property Item updateBar

    property real baseHeight: baseBar ? baseBar.height : 0
    property real searchBarHeight: searchBar ? searchBar.height : 0
    property real updateBarHeight: updateBar ? updateBar.height : 0

    property bool searchBarActive: false
    property bool updateBarActive: false

    height: searchBarHeight + updateBarHeight + baseHeight
    width: parent ? parent.width : 320

    onHeightChanged: {
        if(searchBar)
            searchBar.y = updateBarHeight
        if (baseBar)
            baseBar.y = updateBarHeight + searchBarHeight
    }

    onSearchBarChanged: {
        if (searchBar) {
            searchBar.parent = bars
            searchBar.width = Qt.binding(function() { return bars.width })
        }
    }
    onUpdateBarChanged: {
        if (updateBar) {
            updateBar.parent = bars
            updateBar.width = Qt.binding(function() { return bars.width })
        }
    }
    onBaseBarChanged: {
        if (baseBar) {
            baseBar.parent = bars
            baseBar.width = Qt.binding(function() { return bars.width })
        }
    }

    function reset() {
        searchBarActive = false
        updateBarActive = false
    }
}
