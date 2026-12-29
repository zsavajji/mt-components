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
import Qt.labs.folderlistmodel 1.0
import "utils.js" as JS

Page {
    id: pageList

    title: qsTr("Picker Components")

    // 14 + 8 (from list header margin) = 22
    contentTopMargin: 14

    toolBar: commonTools

    FolderListModel {
        id: pageModel
        nameFilters: ["*Page.qml"]
        showDirs: false
        folder: "pickers"
    }

    ListView {
        id: pageListView

        anchors.fill: parent
        clip: true // needed since the statusbar image is semitransparent

        delegate: ListItem {
            title: JS.cleanFileName(fileName)
            subtitle: fileName
            onClicked: pageStack.push(Qt.resolvedUrl(filePath).toString())
        }

        section.property: "fileName"
        section.criteria: ViewSection.FirstCharacter
        section.delegate: ListSectionItem { }

        model: pageModel
    }
}
