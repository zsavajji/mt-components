import QtQuick 2.0
import QtQuickComponents.Mt 1.0 as Mt

// Creates every type in each module's qmldir and logs "OK <module> <type>" or the errors;
// warnings printed during a creation come right before its line. Ends with a summary.
//   ENV=QML_XHR_ALLOW_FILE_READ=1 scripts/run.sh tests/load-all.qml 60
//   (the qmldirs are read over XHR). A module can be picked: MODULES=QtQuickComponents.Mt
Item {
    id: root
    width: 320; height: 569
    // Mt's pages and ButtonRow read "screen", which the app's ApplicationWindow (Mt's Window) has.
    property Item screen: Mt.Screen {}
    property real __inputPanelVisibleHeight: 0 // Page reads it from ApplicationWindow the same way

    property var modules: [
        "QtQuickComponents.Mt",
        "QtQuickComponents.Mt.Style",
        "QtQuickComponents.Mt.Theme",
        "Savvy",
        "Savvy.Style",
        "SPhone",
        "com.nokia.videocomponent",
        "com.nokia.widgets"
    ]

    function qmldir(module) {
        var xhr = new XMLHttpRequest
        xhr.open("GET", Qt.resolvedUrl("../imports/" + module.replace(/\./g, "/") + "/qmldir"), false)
        xhr.send()
        return xhr.responseText
    }

    function check(module, line) {
        var f = line.trim().split(/\s+/)
        if (f.length !== 3 || !/^[A-Z]/.test(f[0]) && f[0] !== "singleton")
            return true
        var singleton = f[0] === "singleton"
        var type = singleton ? f[1] : f[0]
        var version = singleton ? f[2] : f[1]
        var src = "import QtQuick 2.0; import " + module + " " + version + "; "
            + (singleton ? "QtObject { property var t: " + type + " }" : type + " {}")
        try {
            var o = Qt.createQmlObject(src, root, module + "/" + type)
            o.destroy()
            console.log("OK", module, type)
            return true
        } catch (e) {
            var msgs = e.qmlErrors ? e.qmlErrors.map(function (q) { return q.lineNumber + ": " + q.message }) : [String(e)]
            console.log("FAIL", module, type, "|", msgs.join(" | "))
            return false
        }
    }

    Component.onCompleted: {
        var ok = 0, failed = []
        for (var m = 0; m < modules.length; ++m) {
            var lines = qmldir(modules[m]).split("\n")
            for (var i = 0; i < lines.length; ++i) {
                if (lines[i].split(/\s+/).length < 3 || lines[i][0] === "#")
                    continue
                if (check(modules[m], lines[i])) ++ok; else failed.push(lines[i].trim().split(/\s+/)[0])
            }
        }
        console.log("DONE", ok, "ok,", failed.length, "failed:", failed.join(" "))
    }
}
