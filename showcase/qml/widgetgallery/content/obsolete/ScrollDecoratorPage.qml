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
import QtQuickComponents.Mt 1.0

Page {
    id: root

    title: "Scroll Decorator"

    tools: commonTools

    // add a rectangle to get a background color
    Rectangle {
        anchors.fill: parent
        color: "lightgrey"
    }

    Item {
        anchors.fill: parent

        // Test case 1: a list which can be flicked to one direction at a time
        ListView {
            id: flick
            orientation: ListView.Horizontal
            width: (flick.orientation == ListView.Horizontal) ? parent.width : 150
            height: (flick.orientation == ListView.Vertical) ? parent.height : 150
            delegate:  Rectangle {
                width: (flick.orientation == ListView.Horizontal) ? 150 : parent.width
                height: (flick.orientation == ListView.Vertical) ? 150 : parent.height
                border.color: "#000"
                border.width: 1
                color: (index % 2 == 0) ? "#aaaadd" : "#ccccff"
                Text {
                    anchors.centerIn: parent
                    text: "Item: " + index
                }
            }
            model: 20
        }
        ScrollDecorator { flickableItem: flick }


        // Test case 2: an area which can be flicked to both direction at the same time
        Flickable {
            id: flickBoth
            x: 150
            y: 150
            contentWidth: 400
            contentHeight: 300
            width: root.width-x
            height: root.height-y
            clip: true
            contentX: 70 // Adjust so that the text is in the middle
            contentY: 120

            Rectangle {
                opacity: 0.5
                rotation: 90
                anchors.fill: parent
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#eef" }
                    GradientStop { position: 0.3; color: "#44a" }
                    GradientStop { position: 0.7; color: "#44a" }
                    GradientStop { position: 1.0; color: "#eef" }
                }
            }

            Rectangle {
                opacity: 0.5
                anchors.fill: parent
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#eef" }
                    GradientStop { position: 0.3; color: "#44a" }
                    GradientStop { position: 0.7; color: "#44a" }
                    GradientStop { position: 1.0; color: "#eef" }
                }

                Button {
                    text: "Toggle horizontal/vertical"
                    anchors.centerIn: parent
                    onClicked: {
                        // Clear the scroll position when changing orientation
                        flick.contentX = 0
                        flick.contentY = 0
                        flick.orientation = (flick.orientation == ListView.Horizontal) ? ListView.Vertical : ListView.Horizontal
                    }
                }

            }
        }

        Rectangle {
            anchors.fill: flickBoth
            border { width: 1; color: "#000" }
            color: "transparent"
        }

        ScrollDecorator { flickableItem: flickBoth }
    }

}
