import QtQuick 2.0

SequentialAnimation {

    id : animation

    /*-----------------------------------------------------------------------------*/

    property variant target
    property string property
    property real from
    property real to
    property real bounce
    property int duration

    /*-----------------------------------------------------------------------------*/

    NumberAnimation {
        target : animation.target
        to : animation.to
        property : animation.property
        duration : animation.duration
        easing.type : Easing.InSine
    }

    PauseAnimation { duration: 40 }

    NumberAnimation {
        target : animation.target
        to : animation.to + animation.bounce
        property : animation.property
        duration : animation.duration
        easing.type : Easing.OutSine
    }

    NumberAnimation {
        target : animation.target
        to : animation.to
        property : animation.property
        duration : animation.duration
        easing.type : Easing.InSine
    }

}
