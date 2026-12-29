import QtQuick 2.0
import QtQuickComponents.Mt 1.0

// Run through the showcase with --page ../../../tests/orientation-lock.qml.
// This exercises both locks and the return to automatic orientation.
Page {
    id: probe
    orientationLock: PageOrientation.LockLandscape
    title: "Orientation check"

    Text {
        anchors.centerIn: parent
        text: "orientation=" + probe.orientation + "  " + Math.round(probe.width) + "x" + Math.round(probe.height)
    }
    Timer {
        interval: 3000; running: true; repeat: true
        property int step: 0
        onTriggered: {
            console.log("ORIENTATION", step, "screen", screen.currentOrientation,
                        "allowed", screen.allowedOrientations, "page", probe.orientation,
                        "size", Math.round(probe.width), Math.round(probe.height))
            if (step === 0) probe.orientationLock = PageOrientation.LockPortrait
            else if (step === 1) probe.orientationLock = PageOrientation.Automatic
            else stop()
            ++step
        }
    }
}
