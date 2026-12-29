/****************************************************************************
**
** Copyright (C) 2011 Nokia Corporation and/or its subsidiary(-ies).
** All rights reserved.
**
** This file is part of the Meltemi project, do not distribute
**
****************************************************************************/

import QtQuick 2.0
import "SplitLayout.js" as SV

/*
API usage
    create(dynamic preferred) 1-8 visual QML elements,
    e.g. Label, Text, Image, or create own custom Item e.g.

    SplitLayout {
        ContactListSplitLayoutItem { id: item1; imageSource: "foo.png"; firstLine: "James", secondLine: "Dean" }
        Image {
            property int splitSize
            source: "contact.png"
        }
        Label {
            text: "First Last"
        }
        Item {
            id: myCustomItem
            Row { ..
            }
        }
    }

Size hints
    define splitSize property for child to get a size hint
    property int splitSize: 0
    1 = large: 146 * 146
    2 = medium: 146 * 70
    3 = small: 70 * 70

Margin
    following condition must apply to get pixel perfect margins
    height: (width - margin) % 2 == 0
    unit: (height - margin) % 2 == 0

Editorial layout
    1 items
    | 1 |
    |   |
    2 items
    | 1 ||2|
    |   |
    3 items
    | 1 ||2|
    |   ||3|
    4 items
    | 1 || 2 |
    |   ||3|4|
    5 items
    | 1 ||2|5|
    |   ||3|4|
    6 items
    | 1 ||2|5|
    | 6 ||3|4|
    7 items
    | 1 ||2|5|
    |6|7||3|4|
    8 items
    |1|8||2|5|
    |6|7||3|4|
*/

Item {
    id: root

    // first version supports 298x146 size with margin 6
    property int margin: 6
    // read-only
    property int count: children.length

    // private
    property int __space0: 0
    property int __space1: 0
    property int __space2: 0
    property int __space3: 0

    clip: true

    onChildrenChanged: {
        state = children.length.toString()
        var child = children[children.length - 1]
        child.anchors.fill = root
        // if child has defined splitSize int property, give hint for child sizes
        var splitSizes = SV.getSplitSizes(children.length)
        for (var i=0; i < children.length; i++) {
            if (children[i].splitSize !== undefined) {
                children[i].splitSize = splitSizes[i]
            }
        }
        var unit = (height - margin) / 2
        __space1 = unit + margin
        __space2 = (unit + margin) * 2
        __space3 = (unit + margin) * 3
    }

    states: [
        State {
            name: "1"
            PropertyChanges { target: children[0]; anchors { rightMargin: __space2 } }
        },
        State {
            name: "2"
            extend: "1"
            PropertyChanges { target: children[1]; anchors { leftMargin: __space2; rightMargin: __space1; bottomMargin: __space1 } }
        },
        State {
            name: "3"
            extend: "2"
            PropertyChanges { target: children[2]; anchors { leftMargin: __space2; rightMargin: __space1; topMargin: __space1 } }
        },
        State {
            name: "4"
            extend: "3"
            PropertyChanges { target: children[1]; anchors { rightMargin: __space0 } }
            PropertyChanges { target: children[3]; anchors { leftMargin: __space3; topMargin: __space1 } }
        },
        State {
            name: "5"
            extend: "4"
            PropertyChanges { target: children[1]; anchors { rightMargin: __space1 } }
            PropertyChanges { target: children[4]; anchors { leftMargin: __space3; bottomMargin: __space1 } }
        },
        State {
            name: "6"
            extend: "5"
            PropertyChanges { target: children[0]; anchors { bottomMargin: __space1 } }
            PropertyChanges { target: children[5]; anchors { rightMargin: __space2; topMargin: __space1 } }
        },
        State {
            name: "7"
            extend: "6"
            PropertyChanges { target: children[5]; anchors { rightMargin: __space3 } }
            PropertyChanges { target: children[6]; anchors { leftMargin: __space1; rightMargin: __space2; topMargin: __space1 } }
        },
        State {
            name: "8"
            extend: "7"
            PropertyChanges { target: children[0]; anchors { rightMargin: __space3 } }
            PropertyChanges { target: children[7]; anchors { leftMargin: __space1; rightMargin: __space2; bottomMargin: __space1 } }
        }
    ]
}
