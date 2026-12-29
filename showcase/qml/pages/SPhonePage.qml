import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import SPhone 1.0

// SPhone's UI types (import SPhone 1.0): an older, 240-wide toolkit on the card. Shown on its
// own background, stretched to the page.
Page {
    id: page
    title: "SPhone"
    toolBar: commonTools

    SBackground {
        anchors.fill: parent
        anchors.margins: -page.anchors.margins
        fillMode: Image.Stretch
    }

    Flickable {
        anchors.fill: parent
        contentHeight: col.height
        flickableDirection: Flickable.VerticalFlick
        clip: true

        Column {
            id: col
            width: parent.width
            spacing: 8

            STitleBar {
                width: parent.width
                title: "STitleBar"
                SBattery { x: parent.width - 30; y: 16 }
            }

            STextInput { width: parent.width; textHint: "STextInput" }
            STextInput { width: parent.width; textHint: "Password"; inputMethodHints: Qt.ImhHiddenText }
            STextEdit { width: parent.width; textHint: "STextEdit: grows with the text" }

            Text { text: "SSlider: " + slider.value.toFixed(2); color: "white"; font.pixelSize: 14 }
            SSlider { id: slider; width: parent.width; value: 0.3 }

            Text { text: "SRadioRow: " + (radio.text || "none"); color: "white"; font.pixelSize: 14 }
            SRadioRow {
                id: radio
                width: parent.width; height: 36
                color: "transparent"
                SRadioRowButton { text: "Day" }
                SRadioRowButton { text: "Week" }
                SRadioRowButton { text: "Month" }
            }

            Row {
                spacing: 8
                STextButton { width: 140; height: 36; text: "STextButton"; onClicked: clicks.count++ }
                STextButton { width: 140; height: 36; text: "Inactive"; active: false }
            }
            Text { id: clicks; property int count: 0; text: "Clicked " + count + " times"; color: "white"; font.pixelSize: 14 }

            Text { text: "SListHighlight (tap a row)"; color: "white"; font.pixelSize: 14 }
            ListView {
                id: list
                width: parent.width; height: 42 * 4
                interactive: false
                model: ["Inbox", "Sent", "Drafts", "Archive"]
                highlight: SListHighlight { width: list.width }
                delegate: Item {
                    width: list.width; height: 42
                    Text { x: 12; anchors.verticalCenter: parent.verticalCenter; text: modelData; color: "white"; font.pixelSize: 18 }
                    MouseArea { anchors.fill: parent; onClicked: list.currentIndex = index }
                }
            }

            DateTimeHelper { id: dateTime }
            Text {
                text: "DateTimeHelper: " + Qt.formatDateTime(new Date(), dateTime.dateTimeFormat)
                color: "white"; font.pixelSize: 14
            }
        }
    }
}
