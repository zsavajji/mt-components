import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import com.nokia.videocomponent 1.0

// com.nokia.videocomponent: PlaybackItem (MediaPlayer + VideoOutput), PlaybackControls and Seeker,
// on the phone's own videos. Smooth playback needs the packaged app (GRP::video).
Page {
    id: page
    title: "Video"
    toolBar: commonTools

    property string folder: "/home/user/MyDocs/Movies/"

    Column {
        width: parent.width
        spacing: 10

        ButtonRow {
            width: parent.width
            Button { text: "Nokia Pure"; onClicked: playback.startPlaying("file://" + folder + "Nokia Pure.mp4") }
            Button { text: "Dolby"; onClicked: playback.startPlaying("file://" + folder + "Dolby Soundscapes.mp4") }
        }

        PlaybackItem {
            id: playback
            width: parent.width
            height: width * 9 / 16
            onClicked: paused ? play() : pause()
        }

        PlaybackControls {
            width: parent.width
            height: 60
            isPaused: playback.paused
            videoDuration: playback.videoDuration
            videoPosition: playback.videoPosition
            onPlayClicked: playback.paused ? playback.play() : playback.pause()
            onSeekedTo: playback.seek(value)
        }

        Label { text: "Seeker (drag; made to lie on the video)"; font.pixelSize: 14 }
        Rectangle {
            width: parent.width
            height: 30
            color: "#202020"
            Seeker {
                anchors.fill: parent
                position: playback.videoPosition
                duration: playback.videoDuration
                onSelectedPosition: playback.seek(position * duration)
            }
        }
    }
}
