import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import Savvy 1.0 as Savvy
import Savvy.Style 1.0

// Savvy's two navigation models: PageStack (cards that slide up; drag "Peek" to see the stack)
// and PageSlider (pages that zoom in and out).
Page {
    id: page
    title: "Savvy navigation"
    toolBar: commonTools

    Column {
        id: controls
        width: parent.width
        spacing: 6
        Savvy.PanelHeading { title: "PAGESTACK: " + stack.pageCount + " PAGES" }
        Row {
            spacing: 6
            Button { width: 70; text: "Push"; onClicked: stack.pushPage(stackPage) }
            Button { width: 70; text: "Pop"; enabled: stack.pageCount > 1; onClicked: stack.popPage() }
            Label { anchors.verticalCenter: parent.verticalCenter; text: "Peek" }
        }
        Slider { id: peek; width: parent.width; minimumValue: 0; maximumValue: 160; value: 0 }
    }

    Savvy.PageStack {
        id: stack
        anchors { top: controls.bottom; topMargin: 6; left: parent.left; right: parent.right }
        height: 150
        Component.onCompleted: pushPage(stackPage)
    }

    Component {
        id: stackPage
        Savvy.Page {
            property int n // the stack counts the page after creating it
            Component.onCompleted: n = stack.pageCount + 1
            color: Qt.hsla((n * 0.17) % 1, 0.6, 0.75, 1)
            overshoot: peek.value
            border.color: "#40000000"
            Text {
                x: 10; y: 8
                text: "Stack page " + n
                font.family: SavvyStyle.fonts.light.name
                font.pixelSize: 20
            }
        }
    }

    Savvy.PanelHeading {
        id: sliderHeading
        anchors { top: stack.bottom; topMargin: 10 }
        title: "PAGESLIDER: " + slider.pageCount + " PAGES"
    }
    Row {
        id: sliderButtons
        anchors { top: sliderHeading.bottom; topMargin: 6 }
        spacing: 6
        Button { width: 70; text: "Push"; onClicked: slider.pushPage(sliderPage) }
        Button { width: 70; text: "Pop"; enabled: slider.pageCount > 1; onClicked: slider.popPage() }
    }

    Item {
        anchors { top: sliderButtons.bottom; topMargin: 6; left: parent.left; right: parent.right; bottom: parent.bottom }
        clip: true
        Savvy.PageSlider {
            id: slider
            itemWidth: parent.width
            itemHeight: parent.height
            Component.onCompleted: pushPage(sliderPage)
        }
    }

    Component {
        id: sliderPage
        Savvy.SliderPage {
            id: sp
            property int n
            Component.onCompleted: n = slider.pageCount + 1
            Rectangle {
                anchors.fill: parent
                color: Qt.hsla((sp.n * 0.23) % 1, 0.5, 0.35, 1)
                Text {
                    anchors.centerIn: parent
                    text: "Slider page " + sp.n
                    color: "white"
                    font.family: SavvyStyle.fonts.light.name
                    font.pixelSize: 24
                }
            }
        }
    }
}
