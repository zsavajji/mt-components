pragma Singleton
import QtQuick 2.0

// Replaces DeclarativeTheme, the module API of Mt's C++ plugin (libcomponentsplugin.so).
// Values read from the plugin's getters and qt_metacall; sizes are for 320 wide.
QtObject {
    enum Mode { Light = 1, Dark = 2 }

    property int mode: Theme.Light
    property color accentColor: "#1c94ff"
    readonly property color backgroundColor: mode === Theme.Light ? "white" : "black"
    readonly property color foregroundColor: mode === Theme.Light ? "black" : "white"

    readonly property string fontFamilyRegular: "Nokia Pure Text"
    readonly property string fontFamilyLight: "Nokia Pure Text Light"
    // "Nokia Pure Text Bold" in the plugin. No font has that family (Meltemi's and the N9's
    // bold is "Nokia Pure Text", Bold), so it rendered regular there too; the users that want
    // bold set font.bold.
    readonly property string fontFamilyBold: "Nokia Pure Text"

    readonly property int fontSizeExtraLarge: 20
    readonly property int fontSizeLarge: 18
    readonly property int fontSizeMedium: 16
    readonly property int fontSizeSmall: 14

    readonly property int iconSizeExtraLarge: 54
    readonly property int iconSizeLarge: 32
    readonly property int iconSizeMedium: 20
    readonly property int iconSizeSmall: 16
    readonly property int iconSizeExtraSmall: 16 // deprecated
    readonly property int iconSizeTiny: 16 // deprecated

    readonly property int pageMargin: 11
    readonly property int paddingExtraLarge: 24
    readonly property int paddingLarge: 18
    readonly property int paddingMedium: 12
    readonly property int paddingSmall: 6
    readonly property int paddingExtraSmall: 2

    readonly property int minTouchWidth: 50
    readonly property int minTouchHeight: 32

    property bool __showDebugRect: false
}
