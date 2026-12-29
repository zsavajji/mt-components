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
    id: container; objectName: "ContactIndexTab"
    toolBar: layout
    title: "Contact Picker"

    property variant selections : picker.selections

    function deepcopy(object) {
        return JSON.parse(JSON.stringify(object || {}))
    }

    onSelectionsChanged: {
        // console.log(Object.keys(selections).length)
        // console.log(JSON.stringify(selections))
    }

    ToolBar {
        id: layout
        ButtonRow {
            id:button
            BackIcon {}
            ToolButton {
                id: doneButton
                text:"Done"
                onClicked: {
                    doneButton.visible = false
                    clearButton.visible = false
                    backIcon.visible = true
                    var pickedContacts = deepcopy(picker.selections)
                    contactList.visible = true

                    //console.log(JSON.stringify(selections))

                    for (var i = 0; i < selections.length; i++) {
                        // console.log(JSON.stringify(selections[i]))
                        contactModel.append(pickedContacts[i])
                    }

                    picker.visible = false
                }
            }
            ToolButton {
                id: clearButton
                text:"Clear"
                onClicked: {
                    picker.selections = null
                }
            }
        }
    }

    ListModel {
        id: contactModel
    }

    Component {
        id: contactDelegate
        ListItem {
            title: '<b>Name:</b> ' + (!!model.firstName ? model.firstName : "undefined") + " " + (!!model.lastName ? model.lastName : "undefined")
            subtitle: '<b>Phone:</b> ' + (!!model.phone ? (model.phone.context + ": " + model.phone.value) : "undefined")
            text: '<b>Email:</b> ' + (!!model.email ? (model.email.context + ": " + model.email.value) : "undefined")
        }
    }

    ListView {
        id: contactList
        anchors.fill: parent
        visible: false
        model: contactModel
        delegate: contactDelegate
    }

    ContactPicker {
        id: picker
        anchors.fill: parent
        selectionCriteria: "person"
        multiSelection: true
    }
}
