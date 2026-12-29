import QtQuick 2.0

// Phase 0: a plain page, portrait (rotated in a landscape window), "TOP" at the top.
Rectangle {
    width: 854; height: 480
    color: "black"
    Rectangle {
        anchors.centerIn: parent
        width: 480; height: 854
        rotation: 270
        color: "#1c94ff"
        Text { anchors.horizontalCenter: parent.horizontalCenter; y: 20; text: "TOP"; font.pixelSize: 48; color: "white" }
        Text { anchors.centerIn: parent; text: "hello, Mt"; font.pixelSize: 40; color: "white" }
    }
}
