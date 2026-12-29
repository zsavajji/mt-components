import QtQuick 2.0

// Phase 1.2: which family names resolve on the phone (widths and names logged).
Rectangle {
    width: 854; height: 480
    color: "white"
    Column {
        anchors.centerIn: parent
        rotation: 270
        spacing: 6
        Repeater {
            model: [["Nokia Pure Text", Font.Normal], ["Nokia Pure Text Light", Font.Normal], ["Nokia Pure Text Bold", Font.Normal],
                    ["Nokia Pure Text", Font.Light], ["Nokia Pure Text", Font.Bold], ["Nokia Pure Text Light", Font.Light]]
            Text {
                font.family: modelData[0]; font.weight: modelData[1]; font.pixelSize: 26
                text: "Hamburgefonts " + modelData[0] + " " + modelData[1]
                Component.onCompleted: console.log(modelData[0], modelData[1], "width", Math.round(paintedWidth))
            }
        }
    }
}
