import QtQuick 2.0
import EnumCheck.Theme 1.0
Item {
    // inside the module: sibling types without importing the module
    Component.onCompleted: console.log("inner", PageStatus.Active, DateTime.All, DateTime.TwentyFourHours, Theme.Dark, Theme.accentColor)
}
