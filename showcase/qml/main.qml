import QtQuick 2.0
import QtQuick.Window 2.2
import com.nokia.meego 2.0 as MeeGo
import QtQuickComponents.Mt.Theme 1.0


// The N9 window uses landscape-native coordinates. Rotate the content to the selected
// orientation and scale the gallery from logical pixels to device pixels.
Item {
    id: root
    width: 854; height: 480
    property int requestedOrientation: screen.currentOrientation
    property int orientation: requestedOrientation
    property var orientationAnimation: null

    function animateOrientation() {
        if (orientationAnimation || orientation === requestedOrientation)
            return
        if (!gallery.item) {
            orientation = requestedOrientation
            return
        }
        // Reuse Mt's fade and bounce around the window geometry swap.
        var transition = gallery.item.pageStack.animations.landscapeContentAnimation
        orientationAnimation = transition.createObject(rotationLayer, {container: rotationLayer})
        orientationAnimation.finished.connect(function() {
            orientationAnimation.destroy()
            orientationAnimation = null
            animateOrientation()
        })
        orientationAnimation.start()
    }

    onRequestedOrientationChanged: animateOrientation()

    // MeeGo.StatusBar initializes its own orientation on completion. Keep it
    // synchronized explicitly so that initialization cannot remove a binding.
    onOrientationChanged: statusBar.orientation = orientation
    Component.onCompleted: {
        orientation = requestedOrientation
        statusBar.orientation = orientation
    }
    property bool portrait: orientation === MeeGo.Screen.Portrait || orientation === MeeGo.Screen.PortraitInverted

    Binding {
        target: gallery.item ? gallery.item.screen : null
        property: "currentOrientation"
        value: root.orientation
        when: gallery.item !== null
    }
    Binding {
        target: root.Window.window
        property: "contentOrientation"
        value: root.orientation === MeeGo.Screen.Landscape ? Qt.LandscapeOrientation
             : root.orientation === MeeGo.Screen.LandscapeInverted ? Qt.InvertedLandscapeOrientation
             : root.orientation === MeeGo.Screen.PortraitInverted ? Qt.InvertedPortraitOrientation
             : Qt.PortraitOrientation
        when: root.Window.window !== null
    }

    Item {
        anchors.centerIn: parent
        width: root.portrait ? parent.height : parent.width
        height: root.portrait ? parent.width : parent.height
        rotation: root.orientation === MeeGo.Screen.Landscape ? 0
                : root.orientation === MeeGo.Screen.LandscapeInverted ? 180
                : root.orientation === MeeGo.Screen.PortraitInverted ? 90 : 270

        Item {
            id: rotationLayer
            width: parent.width
            height: parent.height

            function applyOrientation() {
                root.orientation = root.requestedOrientation
            }

            // The phone's own status bar (com.nokia.meego), at 1x. Mt's status bar was Meltemi's
            // compositor's; the gallery's "Toggle statusbar" drives this one.
            MeeGo.StatusBar {
                id: statusBar
                showStatusBar: gallery.item ? gallery.item.showStatusBar : true
            }

            Loader {
                id: gallery
                y: statusBar.visible ? statusBar.height : 0
                width: parent.width / 1.5; height: (parent.height - y) / 1.5
                scale: 1.5
                transformOrigin: Item.TopLeft
                source: "widgetgallery/widgetgallery.qml"
                // For checks: "--page content/core/Dialogs.qml" opens that gallery page at start;
                // "--hitboxes" logs every 4 s the input areas nobody can see (below); "--buttons"
                // logs, 3 s in, the page's buttons and where they are; "--dark" starts in the Dark theme.
                onLoaded: {
                    var args = Qt.application.arguments
                    var i = args.indexOf("--page")
                    if (i >= 0 && i + 1 < args.length)
                        item.pageStack.push(Qt.resolvedUrl("widgetgallery/" + args[i + 1]).toString())
                    hitboxTimer.running = args.indexOf("--hitboxes") >= 0
                    buttonTimer.running = args.indexOf("--buttons") >= 0
                    if (args.indexOf("--dark") >= 0)
                        item.theme = Theme.Dark
                }
            }
        }
    }

    // Warms Qt's distance-field glyph caches (one per face, any size) at start. On the SGX530
    // every later upload of new glyphs, even one, cost 20-160 ms: a hitch whenever a page or a
    // menu showed characters not seen before. Drawn above the window just after the first
    // frame, then dropped. Qt keys the caches by the resolved face and weight: Mt's styles use
    // these.
    Loader {
        id: glyphWarmup
        y: -200
        active: false
        sourceComponent: Column {
            Repeater {
                model: [["Nokia Pure Text", Font.Normal], ["Nokia Pure Text", Font.Bold],
                        ["Nokia Pure Text", Font.DemiBold], ["Nokia Pure Text", Font.Light],
                        ["Nokia Pure Text Light", Font.Normal], ["Nokia Pure Text Light", Font.Bold]]
                Text {
                    font.family: modelData[0]
                    font.weight: modelData[1]
                    text: " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~"
                          + "\u00a0¡©«®°±²³´·º»¿ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏÑÒÓÔÕÖ×ØÙÚÛÜßàáâãäåæçèéêëìíîïñòóôõö÷øùúûüÿ€…–—‘’“”•"
                }
            }
        }
        Timer { running: true; interval: 300; onTriggered: glyphWarmup.active = true }
        Timer { running: true; interval: 4000; onTriggered: glyphWarmup.active = false }
    }

    // Enabled MouseAreas at effective opacity 0: Qt 5 still delivers touches to them (Qt 4's
    // QML didn't), so they swallow taps meant for what's underneath.
    Timer {
        id: hitboxTimer
        interval: 4000
        repeat: true
        onTriggered: { console.log("HITBOX scan"); hitboxes(parent, 1, []) }
    }
    // Visible, enabled things with a clicked signal and a text (Mt's and Savvy's buttons),
    // centres in window pixels (what xtouch takes).
    Timer {
        id: buttonTimer
        interval: 3000
        onTriggered: buttons(parent, 1)
    }
    function buttons(item, opacity) {
        if (!item.visible || !item.enabled)
            return
        var o = opacity * item.opacity
        if (o > 0 && typeof item.clicked === "function" && typeof item.text === "string" && item.text !== ""
                && item.width * item.height > 0) {
            var p = item.mapToItem(null, item.width / 2, item.height / 2)
            if (reachable(item, p))
                console.log("BUTTON", Math.round(p.x), Math.round(p.y), item.text)
        }
        for (var i = 0; i < item.children.length; ++i)
            buttons(item.children[i], o)
    }

    // Inside the gallery's area and not clipped away by an ancestor
    function reachable(item, p) {
        var g = gallery.mapFromItem(null, p.x, p.y)
        if (g.x < 0 || g.y < 0 || g.x >= gallery.width || g.y >= gallery.height)
            return false
        for (var a = item.parent; a; a = a.parent) {
            var q = a.mapFromItem(null, p.x, p.y)
            if (a.clip && (q.x < 0 || q.y < 0 || q.x >= a.width || q.y >= a.height))
                return false
        }
        return true
    }

    function hitboxes(item, opacity, path) {
        if (!item.visible || !item.enabled)
            return
        var o = opacity * item.opacity
        var name = String(item).replace(/\(0x.*$/, "")
        path = path.concat(item.objectName ? name + "#" + item.objectName : name)
        if (o === 0 && name === "QQuickMouseArea" && item.width * item.height > 0) {
            var p = item.mapToItem(null, 0, 0)
            console.log("HITBOX", Math.round(item.width) + "x" + Math.round(item.height), "at", Math.round(p.x) + "," + Math.round(p.y),
                        path.slice(-5).join(" > "))
        }
        for (var i = 0; i < item.children.length; ++i)
            hitboxes(item.children[i], o, path)
    }

    Binding {
        target: screen
        property: "allowedOrientations"
        value: gallery.item ? gallery.item.screen.allowedOrientations : MeeGo.Screen.All
    }
}
