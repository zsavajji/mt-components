/*******************************************************************************
**
** Copyright © 2011 Nokia Corporation and/or its subsidiary(-ies).
** All rights reserved.
** Contact:  Nokia Corporation (qt-info@nokia.com)
**
** This file is part of Qt Quick components
**
** This software, including documentation, is protected by copyright controlled
** by Nokia Corporation.  All rights reserved.  Copying, including reproducing,
** storing, adapting or translating, any or all of this material requires prior
** written consent of Nokia Corporation.  This material also contains
** confidential information which may not be disclosed to others without the
** prior written consent of Nokia.
**
*******************************************************************************/
import QtQuick 2.0
import QtQuickComponents.Mt.Theme 1.0

/*!
    \qmlclass Tumbler
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup pickers
    \since 1.0

    The tumbler is a component allowing selection of one of the values in its model.
    Multiple tumblers can be combined in a Row to allow selection of a combination of values.

    \qml
        Row {
            Tumbler {
                id: listEnglish
                width: 80
                model: ListModel {
                    ListElement { text: "one" }
                    ListElement { text: "two" }
                    ListElement { text: "three" }
                }
                currentIndex: 2
            }

            Tumbler {
                id: listJapanese
                width: 80
                model: ListModel {
                    ListElement { text: "ichi" }
                    ListElement { text: "ni" }
                    ListElement { text: "san" }
                }
                currentIndex: 1
            }
        }
    \endqml
*/

Item {
    id: tumbler

    property ListModel model
    property int currentIndex: 0    // read-write (bound below)
    property bool loop: false
    property int itemHeight: 83
    property bool fontBold: true
    property color textColor: Theme.foregroundColor // N9 port: was "black", black on black in Dark
    property alias backgroundColor: backgroundRect.color
    property Item currentItem       // bound below

    property Component delegate: defaultDelegate
    property bool moving: (loader.item && loader.item.moving)   // read-only
    property bool pressed: (loader.item && loader.item.pressed) // read-only
    property bool highlighted: (tumbler.focus && tumbler.moving || tumbler.pressed) // read-only


    /********************** PRIVATE *************************/

    implicitHeight: itemHeight*2
    onPressedChanged: if(pressed) tumbler.forceActiveFocus()

    Rectangle { // tumbler background/highlight behind text
        id: backgroundRect
        anchors.fill: parent
        color: highlighted ? Theme.accentColor : Theme.backgroundColor
        Behavior on color { ColorAnimation { duration: 100 } }
    }

    Loader {
        id: loader
        anchors.fill: parent
        sourceComponent: loop ? loopingTumblerComponent : tumblerComponent
    }

    // bind the tumbler's currentIndex to that of the current listview/pathview
    Binding { target: tumbler; property: "currentIndex"; value: loader.item ? loader.item.currentIndex : 0 }
    Binding { target: loader.item; property: "currentIndex"; value: tumbler.currentIndex } //mm Why does this result in binding loop? Doesn't work correctly without it!

    Binding { target: tumbler; property: "currentItem"; value: loader.item ? loader.item.currentItem : undefined }
    // N9 port: dropped the reverse Binding, ListView/PathView.currentItem is read-only in Qt 5

    Component {
        id: tumblerComponent
        ListView {
            id: listView

            property alias pressed: mouseArea.pressed

            // An ugly way to for fix this...
            // If the the same delagete (set by developer) is used with multiple Tumblers
            // then accessing these via id won't work.
            // Needed properties should be added as attached properties from the plugin.
            // Now e.g. ListView.view.highlighted can be used, but it should not be the final way.
            property Item view: tumbler                     // Temporary hack: the delegate should access this via Tumbler.view attached property

            anchors.fill: parent
            clip: true
            model: tumbler.model
            preferredHighlightBegin: (listView.height-itemHeight)/2
            preferredHighlightEnd: preferredHighlightBegin
            highlightRangeMode: ListView.StrictlyEnforceRange
            currentIndex: 0
            delegate: tumbler.delegate

            onDragStarted: tumbler.forceActiveFocus()     // triggered on re-flicks (while already moving)
            onMovementStarted: tumbler.forceActiveFocus() // triggered my mouse-wheel
            MouseArea { id: mouseArea; anchors.fill: parent }   // for initial highlighting when pressed before moved
        }
    }

    Component {
        id: loopingTumblerComponent
        PathView {
            id: pathView

            property alias pressed: mouseArea.pressed

            // An ugly way to for fix this...
            // If the the same delagete (set by developer) is used with multiple Tumblers
            // then accessing these via id won't work.
            // Needed properties should be added as attached properties from the plugin.
            // Now e.g. PathView.view.highlighted can be used, but it should not be the final way.
            property Item view: tumbler                     // Temporary hack: the delegate should access this via Tumbler.view attached property

            anchors.fill: parent
            clip: true
            dragMargin: 400
            model: tumbler.model
            preferredHighlightBegin: 0.5 // center current item between 0% and 100%
            preferredHighlightEnd: 0.5
            highlightRangeMode: PathView.StrictlyEnforceRange
            currentIndex: 0
            pathItemCount: height / itemHeight + 2 // fill path with maximum item count + 2 (for margins)

            delegate: tumbler.delegate

            path: Path {
                startX: pathView.width / 2
                startY: -(itemHeight * pathItemCount - pathView.height) / 2

                PathLine {
                    x: pathView.width / 2
                    y: (itemHeight * pathItemCount + pathView.height) / 2
                }
            }

            //QTBUG-21740 onDragStarted: tumbler.forceActiveFocus()     // triggered on re-flicks (while already moving)
            onMovementStarted: tumbler.forceActiveFocus() // triggered my mouse-wheel
            MouseArea { id: mouseArea; anchors.fill: parent }   // for initial highlighting when pressed before moved
        }
    }

    Component {
        id: defaultDelegate
        Item {
            width: tumbler.width
            height: tumbler.itemHeight
            property bool isCurrentItem: index == tumbler.currentIndex
            Text {
                anchors.centerIn: parent
                text: model.text
                font.pixelSize: 36
                font.bold: tumbler.fontBold
                color: {
                    if(!tumbler.highlighted && !parent.isCurrentItem && tumbler.moving) return "lightgray";
                    if(tumbler.highlighted) return "white";
                    // N9 port: the background colour (hidden), was "white", which showed in Dark
                    if(!parent.isCurrentItem) return Theme.backgroundColor;
                    return tumbler.textColor;
                }

                Behavior on color { ColorAnimation { duration: 100 } }
            }
        }
    }
}

