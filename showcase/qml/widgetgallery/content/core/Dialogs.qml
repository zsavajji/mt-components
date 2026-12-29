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
import QtQuickComponents.Mt 1.0

Page {
    toolBar: commonTools

    title: qsTr("Dialogs")

    property ListModel displayModel: ListModel {}

    // Dialog instances
    QueryDialog {
        id: queryDialog

        titleText: qsTr("Query dialog")
        iconSource: settingsDialog.showIcon ? "../../images/squircle.png" : ""
        thumbnailSource: settingsDialog.showThumbnail ? "../../images/thumbnail.png" : ""

        acceptButton.text: qsTr("Lorem ipsum")

        message: largeSwitch.checked ? qsTr("Lorem ipsum dolor sit amet, consectetur adipisici elit, "
               + "sed eiusmod tempor incidunt ut labore et dolore magna aliqua. "
               + "Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris "
               + "nisi ut aliquid ex ea commodi consequat. Quis aute iure reprehenderit "
               + "in voluptate velit esse cillum dolore eu fugiat nulla pariatur. "
               + "Excepteur sint obcaecat cupiditat non proident, sunt in culpa qui "
               + "officia deserunt mollit anim id est laborum.\n\n"
               + "Sed eu arcu vitae nibh suscipit laoreet at nec justo. Suspendisse potenti. "
               + "Pellentesque ac mauris a quam feugiat aliquam id ut ante. Phasellus congue "
               + "libero quis augue hendrerit lobortis. Praesent eleifend egestas risus, "
               + "at euismod felis dapibus quis. Proin in eleifend sem. Proin porttitor ligula "
               + "at risus lobortis varius. Nam sodales semper magna, vel pharetra ipsum convallis id. "
               + "Vestibulum gravida imperdiet tellus non egestas.")
               : qsTr("Lorem ipsum dolor sit amet, consectetur adipisici elit.")

        onStatusChanged: if (status == DialogStatus.Closing) resultLabel.text = qsTr("Query:")
        onAccepted: resultValue.text = qsTr("Accepted")
        onRejected: resultValue.text = qsTr("Rejected")
    }

    SelectionDialog {
        id: singleSelectionDialog

        titleText: qsTr("Selection dialog")
        iconSource: settingsDialog.showIcon ? "../../images/squircle.png" : ""
        thumbnailSource: settingsDialog.showThumbnail ? "../../images/thumbnail.png" : ""

        rejectButton.text: qsTr("Cancel")

        selectedIndex: 1
        model: largeSwitch.checked ? largeSelectionModel : smallSelectionModel

        onStatusChanged: if (status == DialogStatus.Closing) resultLabel.text = qsTr("Selection:")
        onAccepted: resultValue.text = largeSelectionModel.get(singleSelectionDialog.selectedIndex).name
        onRejected: resultValue.text = qsTr("Rejected")
    }

    ListModel {
        id: smallSelectionModel
        ListElement { name: "Item #1" }
        ListElement { name: "Item #2" }
        ListElement { name: "Item #3" }
        ListElement { name: "Item #4" }
    }

    ListModel {
        id: largeSelectionModel
        ListElement { name: "Item #1" }
        ListElement { name: "Item #2" }
        ListElement { name: "Item #3" }
        ListElement { name: "Item #4" }
        ListElement { name: "Item #5" }
        ListElement { name: "Item #6" }
        ListElement { name: "Item #7" }
        ListElement { name: "Item #8" }
        ListElement { name: "Item #9" }
        ListElement { name: "Item #10" }
        ListElement { name: "Item #11" }
        ListElement { name: "Item #12" }
        ListElement { name: "Item #13" }
        ListElement { name: "Item #14" }
        ListElement { name: "Item #15" }
        ListElement { name: "Item #16" }
        ListElement { name: "Item #17" }
        ListElement { name: "Item #18" }
        ListElement { name: "Item #19" }
        ListElement { name: QT_TRID_NOOP("Very long and extremely verbose ListTitle #20") }
    }

    CommonDialog {
        id: settingsDialog

        titleText: qsTr("Settings dialog")

        iconItem: Image {
            source: "../../images/settings.png"
            width: 32
            height: 32
        }

        acceptButton.text: qsTr("Ok")
        rejectButton.text: qsTr("Cancel")

        property bool showIcon: false
        property bool showThumbnail: false
        property bool largeContent: false

        flickableContent: Flickable {
            id: flickable
            contentWidth: column.width
            contentHeight: column.height
            clip: true
            Column {
                id: column
                spacing: 11
                width: flickable.width
                ListActionItem {
                    title: qsTr("Title icon")
                    width: parent.width
                    showPressed: false
                    actionItem: Switch {
                        id: iconSwitch
                        onCheckedChanged: if (checked) thumbnailSwitch.checked = false
                    }
                }
                ListActionItem {
                    title: qsTr("Title thumbnail")
                    width: parent.width
                    showPressed: false
                    actionItem: Switch {
                        id: thumbnailSwitch
                        onCheckedChanged: if (checked) iconSwitch.checked = false
                    }
                }
                ListActionItem {
                    title: qsTr("Large content")
                    width: parent.width
                    showPressed: false
                    actionItem: Switch {
                        id: largeSwitch
                    }
                }
                TextField {
                    id: textField
                    width: parent.width
                    placeholderText: qsTr("Enter some text here")
                }
                TextField {
                    id: textField2
                    width: parent.width
                    placeholderText: qsTr("And more text here")
                }
            }
        }

        onStatusChanged: if (status == DialogStatus.Closing) resultLabel.text = qsTr("Settings:")
        onAccepted: {
            showIcon = iconSwitch.checked;
            showThumbnail = thumbnailSwitch.checked;
            largeContent = largeSwitch.checked;
            resultValue.text = qsTr("Accepted");
        }
        onRejected: {
            iconSwitch.checked = showIcon;
            thumbnailSwitch.checked = showThumbnail;
            largeSwitch.checked = largeContent;
            resultValue.text = qsTr("Rejected");
        }
    }

    // Create page and buttons
    ScrollDecorator {
        flickableItem: container
    }

    Flickable {
        id: container
        anchors.fill: parent
        contentWidth: parent.width
        contentHeight: parent.height
        flickableDirection: Flickable.VerticalFlick
        pressDelay: 100

        Column {
            id: dialogs
            spacing: 11
            width: parent.width

            Button {
                text: qsTr("Query")
                anchors.horizontalCenter: parent.horizontalCenter
                onClicked: queryDialog.open()
            }

            Button {
                text: qsTr("Single Selection")
                anchors.horizontalCenter: parent.horizontalCenter
                onClicked: singleSelectionDialog.open()
            }

            Button {
                text: qsTr("Settings (custom)")
                anchors.horizontalCenter: parent.horizontalCenter
                onClicked: settingsDialog.open()
            }

            Item {
                width: parent.width
                height: parent.spacing
            }

            Column {
                anchors.horizontalCenter: parent.horizontalCenter
                Label {
                    id: resultLabel
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                Label {
                    id: resultValue
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }
    }
}
