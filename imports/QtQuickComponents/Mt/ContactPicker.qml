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
import "private/ContactPicker.js" as Core
import "private"

/*!
    \qmlclass ContactPicker
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup pickers
    \since QtQuickComponents.Mt 1.0

    Experiment API and will be a subject to change in coming weeks.
*/

Item {
    id: contactPickerRoot

    /* public */

    // FYI: selectionCriteria property functionality will most probably change in near future. Stay tuned!
    // Supported values are: phone, email, person, emailOrPhone
    property string selectionCriteria: "person"
    property bool multiSelection: true

    // Selections are not sorted
    property variant selections

    onSelectionsChanged: {
        // ContactPicker API user can clear selections by nulling selection object list
        if (selections === undefined) {
            Core.removeAll()
            contactListView.clearCheckBoxes()

            if (!multiSelection) enabled = true

        } else if (!multiSelection & Core.selectionCount > 0) enabled = false
    }

    ContactPickerListModel  {
        id: contactListModel
        filterMode: contactPickerRoot.selectionCriteria
    }

    // Load first item of list for fast drawing in delegate
    Item {
        id: contactListFirstItemComponent
        height: visible ? childrenRect.height : 0
        width: contactPickerRoot.width
        visible: favPersonsGrid.count > 0
        parent: null // No parent upon loading, later re-parented to delegate

        ListSectionItem {
            id: favPersonsSection
            anchors { top: parent.top; left: parent.left }
            //: List section name to categorize contacts below.
            //% "Favorites"
            //~ loc-layout_id layout=qlm_listsection
            text: qsTr("Favorites") // N9 port: was qsTrId("qtm_contacts_list_section_favorites"), no catalog here
        }

        GridView {
            id: favPersonsGrid
            anchors { top: favPersonsSection.bottom; topMargin: 5; left: parent.left; right: parent.right }
            height: Math.floor((favPersonsGrid.count+2) / 3) * cellHeight
            cellWidth: width / 3
            cellHeight: cellWidth + 2 // +2 required to keep the delegate square with 6 pixel margins
            interactive: false
            model: ContactPickerGridModel {
                filterMode: contactPickerRoot.selectionCriteria
            }
            delegate: ContactPickerGridDelegate {
                checkBoxChecked: !!Core.get(selectionCriteria, model)
                showCheckBox: contactPickerRoot.multiSelection
                onSelected: {
                    if (state) {
                        Core.add(selectionCriteria, model)
                        contactListView.refreshCheckBoxes()
                    } else {
                        Core.remove(selectionCriteria, model)
                        contactListView.refreshCheckBoxes()
                    }
                }
                Connections {
                    target: contactListView
                    onClearCheckBoxes: checkBoxChecked = false
                }
                Connections {
                    target: contactListView
                    onRefreshCheckBoxes: checkBoxChecked = !!Core.get(selectionCriteria, model)
                }
            }
        }
    }

    Component {
        id: contactListDelegateComponent
        Item {
            id: contactListDelegateItem
            height: !model.sectionLabel ? contactListFirstItemComponent.height : contactListDelegate.height
            width: contactPickerRoot.width
            clip: true
            Component.onCompleted: {
                if (!model.sectionLabel) {
                    contactListFirstItemComponent.parent = contactListDelegateItem
                }
            }

            ContactPickerListDelegate {
                id: contactListDelegate
                objectName: "contactListDelegate"
                visible: !!model.sectionLabel
                checkBoxChecked: !!Core.get(selectionCriteria, model)
                showCheckBox: contactPickerRoot.multiSelection
                onSelected: {
                    if (state) {
                        Core.add(selectionCriteria, model)
                        contactListView.refreshCheckBoxes()
                    } else {
                        Core.remove(selectionCriteria, model)
                        contactListView.refreshCheckBoxes()
                    }
                }
                Connections {
                    target: contactListView
                    onClearCheckBoxes: contactListDelegate.checkBoxChecked = false
                }
                Connections {
                    target: contactListView
                    onRefreshCheckBoxes: contactListDelegate.checkBoxChecked = !!Core.get(selectionCriteria, model)
                }
            }
        }
    }

    ListView {
        id: contactListView; objectName: "contactListView"
        anchors { top:parent.top; left: parent.left; right: parent.right; bottom: parent.bottom }
        // TODO: contactListModel.count is not updated properly, perhaps a bug?
        clip: true
        opacity: !parent.enabled ? 0.5 : 1.0
        interactive: parent.enabled
        model: contactListModel
        delegate: contactListDelegateComponent
        section.property: "sectionLabel"
        section.criteria: ViewSection.FirstCharacter
        section.delegate: ListSectionItem {}
        cacheBuffer: 2000

        signal clearCheckBoxes
        signal refreshCheckBoxes

        Behavior on opacity { NumberAnimation {} }
    }
}
