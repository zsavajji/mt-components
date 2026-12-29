pragma Singleton
import QtQuick 2.0
QtObject {
    enum Mode { Light, Dark }
    property int mode: Theme.Light
    property color accentColor: mode === Theme.Dark ? "red" : "blue"
}
