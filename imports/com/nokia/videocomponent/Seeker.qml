/****************************************************************************
**
** Copyright (C) 2011 Nokia Corporation and/or its subsidiary(-ies).
** All rights reserved.
**
** This file is part of the Meltemi project, do not distribute
**
****************************************************************************/

import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import QtQuickComponents.Mt.Theme 1.0
import QtQuickComponents.Mt.Style 1.0

import "content/JsonUtility.js" as JsonUtility

Item {
    id: seeker

    property int position
    property int duration
    property int seekedPosition

    property real __progress: mouseArea.pressed? mouseArea.progress : position / (duration? duration : 1)

    property string __currentPositionString: JsonUtility.formatTime(position)
    property string __seekedPositionString: JsonUtility.formatTime(__progress * duration)
    property string __durationString: JsonUtility.formatTime(duration)

    property SliderStyle style: SliderStyle {}

    property alias mouseArea: mouseArea

    signal selectedPosition(real position)
    signal previous()
    signal next()

    Rectangle {
        id: progressBox

        anchors { top: parent.top; bottom: parent.bottom; left: parent.left; }
        color: Theme.accentColor
        width: __progress * parent.width
    }

    Item {
        id: dragPane

        anchors{ left: parent.left; leftMargin: 20; right: parent.right; rightMargin: 20; top: parent.top; bottom:  parent.bottom }
        MouseArea {
            id: mouseArea
            property real progress: dragCursorItem.x / (mouseArea.width-dragCursorItem.width)

            anchors.fill: parent
            drag.target: dragCursorItem
            drag.axis: Drag.XAxis
            drag.minimumX: 0
            drag.maximumX: mouseArea.width-dragCursorItem.width

            onPressed: {
                dragCursorItem.x = mouse.x
            }
            onReleased: {
                seeker.selectedPosition(mouseArea.progress)
                seekedPosition = __progress*duration
            }
            onDoubleClicked: {
                mouse.x < width/2? seeker.previous() : seeker.next()
            }
        }

        Item {
            id: dragCursorItem

            width:1
            height:3
        }
    }

    Text {
        anchors { left: parent.left; verticalCenter: parent.verticalCenter; rightMargin: 5 }
        text: __currentPositionString
        color: "white"
        font.pixelSize: Theme.fontSizeSmall
        font.family: Theme.fontFamilyRegular
    }

    Text {
        anchors { right:parent.right; verticalCenter: parent.verticalCenter; rightMargin: 5 }
        text: __durationString
        color: "white"
        font.pixelSize: Theme.fontSizeSmall
        font.family: Theme.fontFamilyRegular
    }

    ColorizedImage {
        id: indicatorBackground

        width: Math.max(30, label.width + 12)
        y: -(height+arrow.height)

        source: seeker.style.valueBackground
        opacity: mouseArea.pressed? 1 : 0

        ColorizedImage {
            id: arrow
            source: seeker.style.labelArrowDown
            anchors.top: indicatorBackground.bottom
            anchors.horizontalCenter: parent.horizontalCenter
        }
        Text {
            id: label
            anchors.baseline: indicatorBackground.bottom
            anchors.baselineOffset: -6
            anchors.horizontalCenter: indicatorBackground.horizontalCenter
            text: seeker.__seekedPositionString
            color: seeker.style.textColor
            font.pixelSize: seeker.style.fontPixelSize
            font.family: seeker.style.fontFamily
        }

        Behavior on opacity {
            NumberAnimation {
                duration: 200
                easing.type: Easing.OutCubic
            }
        }

        Connections {
            target: progressBox
            onWidthChanged: {
                var newX = progressBox.width - indicatorBackground.width / 2
                if (newX >= 0 && newX + indicatorBackground.width <= seeker.width) {
                    indicatorBackground.x = newX
                }
            }
        }
    }
}
