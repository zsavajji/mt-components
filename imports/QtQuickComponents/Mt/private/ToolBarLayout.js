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

// a back icon + 2 or 3 tabs treated as special cases to make it look "natural"
var SPACING_BACK_2_TABS = 39;
var SPACING_BACK_3_TABS = 22;

// button rows have special margins when placed inside toolbar
var BUTTON_ROW_LEFT_MARGIN = 17;
var BUTTON_ROW_RIGHT_MARGIN = 16;

var self = null;
var count = 0;
var usedWidth = 0;
var expandItems = [];

function create(layout) {
    self = layout;
    self.widthChanged.connect(relayout);
    self.__visibilityGroup.visibleItemsChanged.connect(reinitialize);

    if (self.children && self.children.length)
        reinitialize();
}

function destroy() {
    if (self) {
        self.widthChanged.disconnect(relayout);
        self.__visibilityGroup.visibleItemsChanged.disconnect(reinitialize);
        self = undefined;
    }
}

function reinitialize() {

    usedWidth = 0;
    expandItems = [];
    self.__hasBackIcon = false;

    var visibleItems = self.__visibilityGroup.visibleItems;
    count = visibleItems ? visibleItems.length : 0;
    if (!count)
        return;

    visibleItems.forEach(function(item, i) {
        if (item.__isBackIcon)
            self.__hasBackIcon = true;
        if (item.__parentLayout !== undefined)
            item.__parentLayout = self;

        if (item.__buttonRow) {
            item.style.buttonRowLeftMargin = BUTTON_ROW_LEFT_MARGIN;
            item.style.buttonRowRightMargin = BUTTON_ROW_RIGHT_MARGIN;
        }

        if (item.__expanding || item.__buttonRow)
            expandItems.push(item);
        else
            usedWidth += item.width;
    });

    // a lonely back icon has to be treated as a special case since it cannot be
    // aligned to the left by using spacing like all the other cases are handled
    var row = self.__visibilityGroup.container;
    if (self.__hasBackIcon && count === 1) {
        row.anchors.horizontalCenter = undefined;
        row.anchors.left = self.left;
    } else {
        row.anchors.left = undefined;
        row.anchors.horizontalCenter = self.horizontalCenter;
    }

    relayout();
}

function relayout() {

    var row = self.__visibilityGroup.container;
    if (self.width === 0 || !row)
        return;

    // distribute available space for "expanding" items
    var totalWidth = usedWidth;
    if (expandItems.length) {
        var expandWidth = (self.width - usedWidth) / expandItems.length;
        expandItems.forEach(function(item, i) {
            item.width = expandWidth;
            totalWidth += expandWidth;
        });
    }

    // calculate the spacing between items
    row.anchors.horizontalCenterOffset = 0;
    if (self.__parentLayout && self.__parentLayout.__hasBackIcon && (count === 2 || count === 3)) {
        // special cases to achieve "natural" look
        //  ___________
        // |_<_|_x___x_| (back + 2 tabs)
        //  ___________
        // |_<_|_x_x_x_| (back + 3 tabs)
        //
        row.spacing = count === 3 ? SPACING_BACK_3_TABS : SPACING_BACK_2_TABS;
        if (count === 2)
            row.anchors.horizontalCenterOffset = 1;
    } else if (count > 1 && count < 5) {
        //  ___________
        // |__x__x__x__| (equally diviced spacing)
        //
        var totalSpacing = Math.max(0, self.width - totalWidth);
        if (!self.__hasBackIcon) {
            //  ___________
            // |_<___x___x_| (back icon exists -> no spacing in the beginning nor the end)
            //
            totalSpacing -= totalSpacing / count;
        }
        row.spacing = Math.round(totalSpacing / (count - 1));
    } else {
        //  ___________
        // |_x_x_x_x_x_| (empty or full -> no spacing)
        //
        row.spacing = 0;
    }
}
