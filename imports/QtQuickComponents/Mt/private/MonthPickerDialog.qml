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
import "../Style"

CommonDialog {
    id: root

    style: CommonDialogStyle {
        contentTopMargin: 0
        contentMaxHeight: 320
    }

    property date seedMonth: new Date()
    property int minimalYear: 1920
    property int maximalYear: 2040

    titleText: qsTr("Select month:")
    rejectButtonText: qsTr("Cancel")

    flickableContent: ListView {
        id: monthList

        clip: true

        model: ListModel { id: monthListModel }

        highlightFollowsCurrentItem: true
        preferredHighlightBegin: monthList.height*0.3
        preferredHighlightEnd: monthList.height*0.6
        highlightRangeMode: ListView.StrictlyEnforceRange

        section.property: "year"
        section.criteria: ViewSection.FullString
        section.delegate: Item {
            id: sectionDelegate

            property ListSectionItemStyle style: ListSectionItemStyle {}

            anchors.left: parent.left
            anchors.right: parent.right

            height: 34

            Label {
                id: sectionLabel

                text: section
                font.weight: sectionDelegate.style.weight
                font.pixelSize: sectionDelegate.style.size
                font.capitalization: sectionDelegate.style.capitalization
                anchors.baseline: parent.bottom
                anchors.baselineOffset: -12
                anchors.right: parent.right

                elide: Text.ElideRight
                color: sectionDelegate.style.color
            }

            Rectangle {
                anchors.left: parent.left
                anchors.right: sectionLabel.left
                anchors.rightMargin: 10
                height: 2

                anchors.verticalCenter: parent.verticalCenter
                color: sectionDelegate.style.color
            }
        }

        delegate: ListItem {
            title: model.name
            onClicked:  {
                seedMonth = new Date(index / 12 + minimalYear , index % 12, 1)
                root.accept()
            }
        }
    }

    Component.onCompleted: {
        var month = [
                    Qt.formatDateTime(new Date(2000, 0, 1), "MMMM"),
                    Qt.formatDateTime(new Date(2000, 1, 1), "MMMM"),
                    Qt.formatDateTime(new Date(2000, 2, 1), "MMMM"),
                    Qt.formatDateTime(new Date(2000, 3, 1), "MMMM"),
                    Qt.formatDateTime(new Date(2000, 4, 1), "MMMM"),
                    Qt.formatDateTime(new Date(2000, 5, 1), "MMMM"),
                    Qt.formatDateTime(new Date(2000, 6, 1), "MMMM"),
                    Qt.formatDateTime(new Date(2000, 7, 1), "MMMM"),
                    Qt.formatDateTime(new Date(2000, 8, 1), "MMMM"),
                    Qt.formatDateTime(new Date(2000, 9, 1), "MMMM"),
                    Qt.formatDateTime(new Date(2000, 10, 1), "MMMM"),
                    Qt.formatDateTime(new Date(2000, 11, 1), "MMMM")];

        for (var year = minimalYear; year <= maximalYear; year++) {
            for (var i = 0; i < 12; i++)
                monthListModel.append({"name": month[i] + " " + year, "year": year})
        }
    }

    onStatusChanged: {
        if (status == DialogStatus.Opening)
            monthList.currentIndex = seedMonth.getMonth() + (seedMonth.getFullYear() - minimalYear) * 12
    }
}
