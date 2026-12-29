import QtQuick 2.0
import QtQuickComponents.Mt 1.0

// Run through the showcase and rotate the phone in each direction.
Page {
    id: probe
    Text {
        anchors.centerIn: parent
        text: "orientation=" + probe.orientation + "  " + Math.round(probe.width) + "x" + Math.round(probe.height)
    }
    Timer {
        interval: 2000; running: true; repeat: true
        onTriggered: console.log("AUTO", screen.currentOrientation, "page", probe.orientation,
                                 "size", Math.round(probe.width), Math.round(probe.height))
    }
}
