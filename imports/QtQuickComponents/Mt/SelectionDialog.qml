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
import "Style"
import "private"        // CommonDialog

/*!
    \qmlclass SelectionDialog
    \inherits CommonDialog
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup core-and-chrome
    \brief The SelectionDialog is a dialog that allows the user to select an item
    from a list of options.
    \since QtQuickComponents.Mt 1.0

    The SelectionDialog is a dialog that allows the user to select an item
    from a list of options.

    \qml
        SelectionDialog {
            titleText: "Select"
            acceptButtonText: "Ok"
            rejectButtonText: "Cancel"
            selectedIndex: 1

            model: ListModel {
                ListElement { name: "Option #1" }
                ListElement { name: "Option #2" }
                ListElement { name: "Option #3" }
            }
        }
    \endqml

    The dialog is automatically accepted and closed once an item gets selected by the user.
 */

CommonDialog {
    id: root

    /*!
        \qmlproperty model QtQuickComponents.Mt1.0::SelectionDialog::model

        This property holds the model providing data for the selection list.

        The model provides the set of data that is used to create the items
        in the selection view. Models can be created directly in QML or
        provided by C++ model classes. If a C++ model class is used, it must
        be a subclass of QAbstractItemModel or a simple list.

        \sa textRole
    */
    property alias model: listView.model

    /*!
        This property holds the data role used for fetching textual
        data from the model.

        SelectionDialog uses \c modelData by default. The modelData role
        is provided by models that do not have named roles and by
        models that have only one role.

        If the model provides multiple roles  or the model is a subclass
        of QAbstractItemModel, you must specify the role to be used for
        fetching textual data. Notice that QAbstractItemModel uses
        "display" role by default.

        \sa model
    */
    property string textRole: ""

    /*!
        This property holds the index of the selected item.

        The default value is \c -1 (no selection).
    */
    property int selectedIndex: -1   // read & write

    /*!
        \qmlproperty Component QtQuickComponents.Mt1.0::SelectionDialog::delegate

        This property holds the delegate used with the selection list.

        The default value is an instance of ListItem.
    */
    property alias delegate: listView.delegate

    /********************** PRIVATE *************************/
    /*! \internal */
    property SelectionDialogStyle style: SelectionDialogStyle {} // override CommonDialog's style property
    /*! \internal */
    property alias platformStyle: root.style // deprecated (use "style" property)

    /*! \internal */
    onStatusChanged: {
        if (status == DialogStatus.Opening && selectedIndex != -1)
            listView.positionViewAtIndex(selectedIndex, ListView.Center)
    }

    flickableContent: ListView {
        id: listView

        clip: true
        pressDelay: root.style.pressDelay

        delegate: ListItem {
            title: root.textRole !== "" ? model[root.textRole] : modelData
            /*! \internal */
            onClicked: {
                root.selectedIndex = index;
                root.accept();
            }
        }
    }
}
