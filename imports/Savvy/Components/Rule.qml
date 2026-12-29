import QtQuick 2.0
import Savvy.Style 1.0 // SavvyStyle: was the root object "savvy"

Item {
    width: parent ? parent.width : 320 // was savvy.width
    height: 16

    Rectangle {
        x: 6
        y: 8
        width: parent.width-12
        height: 1
        color: "#33000000"
    }

}
