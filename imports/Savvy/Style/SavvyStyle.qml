pragma Singleton
import QtQuick 2.0
import "../Fonts"

// The globals Savvy's controls read from its root object ("savvy" in Savvy.qml).
QtObject {
    property color accentColor: "#1c94ff"
    property Item fonts: Fonts {} // .regular, .light, .bold: FontLoaders for Nokia Pure
}
