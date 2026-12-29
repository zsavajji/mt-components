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

ViewHeader {
    id: searchHeader

    baseBar: filterBox
    searchBar: searchBox
    updateBar: updateBox

    onUpdateBarActiveChanged: {
        if (searchHeader.updateBarActive)
            updateTimer.restart();
    }

    Timer {
        id: updateTimer
        interval: 1000
        onTriggered: {
            searchHeader.reset();
        }
    }

    Header {
        id: filterBox

        title: qsTr("Drag down on content")

        OptionMenu {
            MenuItem {
                text: qsTr("Search and Update");
                onClicked: {
                    searchBar=searchBox; searchBox.visible=true;
                    updateBar=updateBox; updateBox.visible=true;
                }
            }
            MenuItem {
                text: qsTr("Only Search");
                onClicked: {
                    searchBar=searchBox; searchBox.visible=true;
                    updateBar=null; updateBox.visible=false
                }
            }
            MenuItem {
                text: qsTr("Only Update");
                onClicked: {
                    searchBar=null; searchBox.visible = false;
                    updateBar=updateBox
                }
            }

            //            BUG: disabling both search and update positions the filter incorrectly
            //            MenuItem { text: "Only Filter"; onClicked: {searchHeader.searchBar=null; searchHeader.updateBar=null;} }
        }
    }

    TextField {
        id: searchBox
        style.paddingRight: searchIcon.width
        placeholderText: qsTr("Search active: %1").arg(searchHeader.searchBarActive)
        viewAutoScroll: false

        ToolIcon {
            id: searchIcon
            anchors.right: searchBox.right
            anchors.verticalCenter: searchBox.verticalCenter
            iconId: searchBox.text === "" ? "search" : "cancel"
            onClicked: searchBox.text = ""
        }
    }

    Rectangle {
        id: updateBox
        height: 80
        color: "gray"
        Text {
            anchors.centerIn: parent
            text: qsTr("Updating...: %1").arg(searchHeader.updateBarActive)
            color: "black"
        }
    }
}
