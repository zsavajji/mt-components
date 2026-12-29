import QtQuick 2.0

Rectangle {
    id: page
    anchors.fill: parent
    color: "white"

    property int overshoot: 0
    property bool current: false
    property bool stacked: false
    property int margin:  0
}
