import QtQuick 2.0
import EnumCheck 1.0
import EnumCheck.Theme 1.0

// Phase 1.1: expected "outer 3 7 1 0 1 #0000ff", "inner 3 7 2 1 #0000ff", "after 1 #ff0000".
Item {
    Inner {}
    Component.onCompleted: {
        console.log("outer", PageStatus.Active, DateTime.All, DateTime.TwelveHours, Theme.Light, Theme.Dark, Theme.accentColor)
        Theme.mode = Theme.Dark
        console.log("after", Theme.mode, Theme.accentColor)
    }
}
