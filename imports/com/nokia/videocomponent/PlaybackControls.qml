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

import "content"
import "content/JsonUtility.js" as JsonUtility

Item {
    id: playbackControls
    objectName: "playbackControls"

    //TODO: Lets keep these hardcoded until we get our own graphics
    property int playButtonWidth: 47
    property int playButtonHeight: 47
    property int playButtonImageSize: 25
    property int videoDuration: 0
    property int videoPosition: 0
    property bool isVideoSeekable: false
    property bool isPaused: true
    property bool seekerActivity: false

    signal playClicked
    //TODO: Check all the num value types for video length information !!!
    signal seekedTo(int value)

    function seekBarEnabled(enable) {
        sliderCompo.enabled = enable
    }

    PlayButton {
        id: playButton
        objectName: "playButton"

        anchors { left: parent.left; verticalCenter: parent.verticalCenter }
        width: playButtonWidth
        height: playButtonHeight

        //TODO: Change graphics when video related available
        bgImagePath: "../images/qgm-musicplayer-button_background_big.png"
        imagePath: isPaused ?  "../images/qgm-musicplayer-play-up.png" : "../images/qgm-musicplayer-pause-up.png"
        pressedImagePath: isPaused ? "../images/qgm-musicplayer-play-pressed.png" :  "../images/qgm-musicplayer-pause-pressed.png"
        imageSize: playButtonImageSize

        onClicked: {
            playClicked()
        }
    }

    Item {
        id:slider
        objectName: "slider"

        anchors {
            left: playButton.right;
            right:parent.right;
            verticalCenter: parent.verticalCenter;
            leftMargin: 10;
            rightMargin: 10
        }

        Slider {
            id: sliderCompo
            objectName: "sliderCompo"

            width: parent.width
            anchors {
                verticalCenter: parent.verticalCenter;
                horizontalCenter: parent.horizontalCenter
            }

            maximumValue: videoDuration
            minimumValue: 0
            stepSize: 1
            value: videoPosition

            onPressedChanged: {
                playbackControls.seekerActivity = pressed;
                if (!pressed) {
                    seekedTo(value);
                }
            }
        }

        Text {
            id: minValueLabel
            objectName: "minValueLabel"

            anchors {
                left: parent.left;
                top: parent.bottom;
                leftMargin: 5;
                topMargin: 7
            }

            text: JsonUtility.formatTime(videoPosition)
            //TODO: Fix me
            color: Theme.mode === Theme.Light ? "#666666" : "#999999" // N9 port: was "Theme.Light ?", always true
            font.pixelSize: Theme.fontSizeSmall
            font.family: Theme.fontFamilyRegular
        }

        Text {
            id: maxValueLabel
            objectName: "maxValueLabel"

            anchors {
                right: parent.right;
                top: parent.bottom;
                rightMargin: 5;
                topMargin: 7
            }

            text: JsonUtility.formatTime(videoDuration)
            //TODO: Fix me
            color: Theme.mode === Theme.Light ? "#666666" : "#999999" // N9 port: was "Theme.Light ?", always true
            font.pixelSize: Theme.fontSizeSmall
            font.family: Theme.fontFamilyRegular
        }
    }
}
