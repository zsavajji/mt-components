import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import Savvy 1.0 as Savvy
import Savvy.Style 1.0

// Savvy's controls (import Savvy 1.0), each live. Savvy drew them for a 320x480 screen, some on
// black: those sit on dark panels here.
Page {
    id: page
    title: "Savvy"
    toolBar: commonTools

    // RadioList's delegates read itemWidth from the page that uses it, as in Savvy.
    property int itemWidth: flick.width - 20

    Flickable {
        id: flick
        anchors.fill: parent
        contentHeight: col.height + 20
        flickableDirection: Flickable.VerticalFlick
        clip: true

        Column {
            id: col
            width: parent.width
            spacing: 10

            // First: the FilterList below reports its selection while it's being created.
            Text { id: status; x: 10; text: "Tap something"; color: SavvyStyle.accentColor; font.family: SavvyStyle.fonts.regular.name; font.pixelSize: 16 }

            Savvy.TitleBar {
                title: "TitleBar"
                buttonType: "plus"
                options: ListModel { ListElement { name: "Settings" } ListElement { name: "Help" } }
                onButtonClicked: status.text = "TitleBar: plus"
            }
            Savvy.TitleBar {
                filters: ListModel {
                    ListElement { name: "All messages" }
                    ListElement { name: "Unread" }
                    ListElement { name: "Sent" }
                }
                buttonType: "share"
                onFilterChanged: status.text = "FilterList: " + filter
            }

            Savvy.PanelHeading { title: "BUTTON, TOGGLE, TICK" }
            Rectangle {
                width: parent.width; height: 60
                color: "black"
                Row {
                    anchors.centerIn: parent
                    spacing: 24
                    Savvy.Button { anchors.verticalCenter: parent.verticalCenter; text: "Button"; onClicked: status.text = "Button clicked" }
                    Savvy.Toggle { anchors.verticalCenter: parent.verticalCenter; onValueChanged: status.text = "Toggle: " + value }
                    Savvy.Tick { anchors.verticalCenter: parent.verticalCenter; onClicked: status.text = "Tick: " + !value }
                }
            }

            Savvy.PanelHeading { title: "RADIOLIST" }
            Rectangle {
                width: parent.width; height: radio.childrenRect.height
                color: "black"
                Savvy.RadioList {
                    id: radio
                    x: 10
                    items: ListModel { ListElement { title: "Single SIM" } ListElement { title: "Dual SIM" } ListElement { title: "Ask every time" } }
                    onSelectionChanged: status.text = "RadioList: " + selection
                }
            }

            Savvy.Rule {}

            Savvy.PanelHeading { title: "PANEL" }
            Savvy.Panel { width: parent.width; height: 60; title: "RAISED"; sub: "Panel, raised" }
            Savvy.Panel { width: parent.width; height: 60; title: "FLAT"; sub: "Panel, not raised"; raised: false }

            Savvy.PanelHeading { title: "SEARCHBAR" }
            Savvy.SearchBar { onSearchText: status.text = "Search: " + str }

            Savvy.PanelHeading { title: "CLOCK (LIVE ICON)" }
            Item {
                width: parent.width; height: 70
                // The clock is a 200 px face scaled 0.3 about its 60x60 centre: 21 px off.
                Savvy.Clock { x: 10 - 21; y: 5 - 21 }
            }

            Savvy.PanelHeading { title: "TOOLBAR" }
            Item {
                width: parent.width; height: 48 + 12
                Savvy.Toolbar {
                    model: ListModel {
                        ListElement { icon: "back" } ListElement { icon: "new" }
                        ListElement { icon: "refresh" } ListElement { icon: "menu" }
                    }
                    onClicked: status.text = "Toolbar: " + selection
                }
            }
            Item {
                width: parent.width; height: 48 + 12
                Savvy.Toolbar {
                    darkBg: true
                    model: ListModel {
                        ListElement { icon: "back" } ListElement { icon: "add" }
                        ListElement { icon: "share" } ListElement { icon: "forward" }
                    }
                    onClicked: status.text = "Toolbar (dark): " + selection
                }
            }

            Savvy.PanelHeading { title: "BOTTOMBAR" }
            Savvy.BottomBar {
                listModel: ListModel {
                    ListElement { icon: "dialler" } ListElement { icon: "recent" }
                    ListElement { icon: "contacts" } ListElement { icon: "social" }
                }
                onClick: status.text = "BottomBar: " + currentIndex
            }
            Savvy.BottomBar {
                darkVersion: true
                listModel: ListModel { ListElement { icon: "photos" } ListElement { icon: "albums" } }
                onClick: status.text = "BottomBar (dark): " + currentIndex
            }

            Savvy.PanelHeading { title: "COLORIZERCOMP (GREYSCALE SHADER)" }
            Item {
                id: colorized
                width: parent.width; height: 80
                Row {
                    id: swatches
                    spacing: 4
                    Repeater {
                        model: 6
                        Rectangle { width: 46; height: 80; color: Qt.hsla(index / 6, 0.8, 0.5, 1) }
                    }
                }
                Savvy.ColorizerComp {
                    id: colorizer
                    theItem: swatches
                    hideParent: true
                    decolorize: fade.value
                }
            }
            Slider { id: fade; width: parent.width; minimumValue: 0; maximumValue: 1; value: 0.5 }
            Row {
                spacing: 6
                Button { width: 90; text: "Bend left"; onClicked: colorizer.state = "bendLeft" }
                Button { width: 90; text: "Flat"; onClicked: colorizer.state = "" }
                Button { width: 90; text: "Bend right"; onClicked: colorizer.state = "bendRight" }
            }

            Savvy.PanelHeading { title: "BOUNCE ANIMATIONS" }
            Item {
                width: parent.width; height: 70
                Rectangle { id: ball; x: 10; y: 5; width: 30; height: 30; radius: 15; color: SavvyStyle.accentColor }
                Savvy.BounceAnimation { id: bounceRight; target: ball; property: "x"; from: ball.x; to: 250; bounce: -20; duration: 400 }
                Savvy.Bounce { id: bounceBack; target: ball; property: "x"; from: ball.x; to: 10; bounce: 12; duration: 200 }
                Button { x: 10; y: 40; width: 120; text: "Bounce"; onClicked: ball.x > 100 ? bounceBack.start() : bounceRight.start() }
            }

            Savvy.PanelHeading { title: "SWIPETRANSITION" }
            Item {
                id: swipeArea
                width: parent.width; height: 120
                clip: true
                // The page SwipeTransition draws (blurred, grey, shaded) in the space the
                // foreground page leaves as it slides.
                Rectangle {
                    id: nextPage
                    width: swipeArea.width; height: swipeArea.height
                    color: "#ffd24a"
                    Text { anchors.centerIn: parent; text: "Next page"; font.pixelSize: 24 }
                }
                Rectangle {
                    id: fg
                    x: swipe.value * swipeArea.width
                    width: swipeArea.width; height: swipeArea.height
                    color: SavvyStyle.accentColor
                    Text { anchors.centerIn: parent; text: "Current page"; color: "white"; font.pixelSize: 24 }
                }
                Savvy.SwipeTransition {
                    source: nextPage
                    fgItem: fg
                    swipeX: swipe.value
                    visible: Math.abs(swipe.value) > 0.01
                }
            }
            Slider { id: swipe; width: parent.width; minimumValue: -1; maximumValue: 1; value: -0.4 }

            Savvy.PanelHeading { title: "NAVIGATION" }
            Button {
                width: parent.width
                text: "PageStack and PageSlider"
                onClicked: pageStack.push(Qt.resolvedUrl("SavvyNavPage.qml").toString())
            }
        }
    }
}
