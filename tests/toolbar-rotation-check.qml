import QtQuick 2.0
import QtQuickComponents.Mt 1.0

Page {
    id: probe
    title: "Toolbar rotation check"
    toolBar: commonTools
    orientationLock: PageOrientation.LockPortrait
    Timer {
        interval: 3000
        running: true
        onTriggered: probe.orientationLock = PageOrientation.LockLandscape
    }
}
