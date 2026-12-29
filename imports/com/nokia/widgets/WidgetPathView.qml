/****************************************************************************
**
** This file is a part of the Widgetywidget module of Gadgetygadget subsystem.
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
import QtQuick 2.0
import QtQuickComponents.Mt.Style 1.0

PathView
{
    id: pathView
    property alias startXWhenTwoObjects: pathStyle.startX
    property alias centerXWhenTwoObjects: pathCenter.x
    property alias endXWhenTwoObjects: pathEnding.x

    property alias objectToAddlistModel: pathViewListModel
    property bool shrink: false //true

    function appendObject(obj) {
        pathViewListModel.append({ "dataObject": obj });
    }

    function clearModel() {
        pathViewListModel.clear()
    }

    // object properties
    preferredHighlightBegin: 0.5
    preferredHighlightEnd: 0.5
    pathItemCount: 3
    interactive: true
    model: pathViewListModel
    path: pathStyle
    delegate: widgetDelegate
    height: 70

    // list of objects that are passed from launching application that is uses as model for path view
    ListModel
    {
        id: pathViewListModel
    }

    Component {
        id: widgetDelegate

        // N9 port: AutoIconWidget isn't in this build of the widgets
        AutoTileWidget {
            dataObject: model.dataObject
            width: 80
        }
    }

    // path defined for an non media icons (no rotation and icons on left and right side are smaller)
    Path {
        id: pathStyle

        startX: (shrink) ? ((parent.width / 4) + (parent.width / 8)) : 12
        startY: 40
        PathAttribute {name: "z"; value: 0}
        PathLine {
            id: pathCenter

            x: (pathView.width/2) - 16 //because pathView is not centered - offset of 16
            y: 40
        }
        PathAttribute {name: "z"; value: 100}
        PathLine {
            id: pathEnding

            x: (shrink) ? ((parent.width / 2) + (parent.width / 8)) : (pathView.width) - 12
            y: 40
        }
        PathAttribute {name: "z"; value: 0}
    }

    // Behaviours that animate the move back of the whole path view movement
    Behavior on opacity {
        NumberAnimation { easing.type: Easing.InOutQuad; easing.amplitude: 3.0; easing.period: 2.0; duration: 200}
    }
    Behavior on x {
        NumberAnimation { easing.type: Easing.InElastic; easing.amplitude: 3.0; easing.period: 2.0; duration: 300}
    }
    Behavior on y {
        NumberAnimation { easing.type: Easing.InElastic; easing.amplitude: 3.0; easing.period: 2.0; duration: 300}
    }
}
