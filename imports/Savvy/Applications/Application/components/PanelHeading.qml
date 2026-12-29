import QtQuick 2.0
import Savvy.Style 1.0 // SavvyStyle: was the root object "savvy"

Item {
    property string title: 'HEADING'

    width: parent.width
    height: txt.height + 4

    Text {
        id: txt
        text: title
        font.family: SavvyStyle.fonts.bold.name
        font.weight: Font.Bold
        font.pixelSize: 14
        color: SavvyStyle.accentColor
    }

}
