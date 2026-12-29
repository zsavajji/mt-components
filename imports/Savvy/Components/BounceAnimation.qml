import QtQuick 2.0

SequentialAnimation {
    id: main
    property variant target
    property string property
    property real from
    property real to
    property real bounce
    property int duration
    property int bounceDuration: duration * bounce / (from - to) + 40

    NumberAnimation {
        target: main.target
        to: main.to
        property: main.property
        duration: main.duration
        easing.type: Easing.InQuart
    }
    PauseAnimation { duration: 40 }
    NumberAnimation {
        target: main.target
        to: main.to + main.bounce
        property: main.property
        duration: main.bounceDuration
        easing.type: Easing.OutSine
    }
    NumberAnimation {
        target: main.target
        to: main.to
        property: main.property
        duration: main.bounceDuration
        easing.type: Easing.InSine
    }
}
