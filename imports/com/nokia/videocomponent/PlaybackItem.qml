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
import QtMultimedia 5.15 // N9 port: 4.0, the pre-alpha version

import "content/VideoComponentConstants.js" as VideoComponentConstants

Item {
    id: playbackItem
    objectName: "playbackItem"

    property int videoDuration: player.duration
    property int videoPosition: player.position

    // N9 port: pre-alpha's MediaPlayer.paused; true when stopped too, so the play button shows
    property bool paused: player.playbackState !== MediaPlayer.PlayingState
    property bool seekable: false

    signal playbackFinished
    signal clicked
    signal next
    signal previous

    //TODO: A temporary property for a test dummy data
    property string prefix: "../data/"

    function play() {
        player.play()
    }

    function pause() {
        player.pause()
    }

    function seek(value) {
        //TODO: Disabled until proper content is available
        // if (seekable) {
        player.seek(value) // N9 port: position is read-only in Qt 5.15
        // }
    }

    function stop() {
        player.stop()
    }

    function startPlaying(videoUrl, startPosition) {
        //TODO: Always false, check when functional
        seekable = player.seekable

        if (videoUrl.indexOf(prefix)) {
            player.source = videoUrl
        } else {
            //TODO: Remove when not needed
            player.source =  "../../../../applications/video/data/video.ogg"
        }

        // TODO uncomment after functionality is added to QtMultimedia
        //if (typeof(startPosition) === "number")
        //    player.position = startPosition

        player.play()
    }

    MediaPlayer {
        id: player
        objectName: "player"

        onStopped: {
            if (status === MediaPlayer.EndOfMedia) {
                playbackFinished()
            }
        }
    }

    Rectangle {
        id: videoRect
        objectName: "videoRect"

        anchors.fill: parent
        color: "black"

        VideoOutput {
            id: videoOutput
            objectName: "videoOutput"

            source: player
            anchors.fill: parent
            visible: !busyIndicator.visible
        }

        BusyIndicator {
            id: busyIndicator
            objectName: "busyIndicator"

            style.size: "medium"
            anchors.centerIn: parent
            //TODO: Check this if videoOutput is visible at the sametime -> Graphical corruption ?
            visible: player.status === MediaPlayer.Loading
        }

        PinchArea {
            id: pinchArea
            objectName: "pinchArea"

            anchors.fill: parent

            onPinchUpdated: {
                if (pinch.scale > 1) {
                    videoOutput.fillMode = VideoOutput.Stretch
                } else {
                    videoOutput.fillMode = VideoOutput.PreserveAspectFit
                }
            }

            MouseArea {
                id: mouseArea
                objectName: "mouseArea"

                property int startPosX
                property int startPosY
                property bool isFlicking: false

                anchors.fill: parent

                onClicked: {
                    playbackItem.clicked()
                }

                onPressed: {
                    startPosX = mouseX
                    startPosY = mouseY
                }

                onReleased: {
                    isFlicking = false
                }

                onPositionChanged: {
                    if (Math.abs(startPosY - mouseY) < VideoComponentConstants.MAX_Y_OFFSET &&
                        Math.abs(startPosX - mouseX) > VideoComponentConstants.MAX_X_OFFSET &&
                        !isFlicking) {
                        isFlicking = true
                        if (startPosX < mouseX)
                            playbackItem.previous()
                        else
                            playbackItem.next()
                    }
                }
            }
        }
    }
}
