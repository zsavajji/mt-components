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
import QtQuickComponents.Mt.Style 1.0
import QtQuickComponents.Mt.Theme 1.0
import "content/utils.js" as JS
import Qt.labs.folderlistmodel 1.0

ApplicationWindow {
    id: app

    property bool showFpsCounter: false
    property bool showDebugRect: false

    // let the ApplicationWindow push the first page
    initialPage: pageList

    // have an icon in the top-left corner
    appIcon: Image { source: "icon.png" }

    // Add a toolbar with a tool button which
    // pops the stack, bringing you back to the
    // previous page
    ToolBar {
        id: commonTools
        visible: false

        BackIcon {}

        // FPS Counter for toolbar so that all pages can be measured.
        FpsCounter {
            visible: showFpsCounter
        }
    }

    // The first page declared inline. This could also be a
    // separate file
    Page {
        id: pageList

        //: page title
        title: qsTr("Component Gallery for Meltemi")

        contentTopMargin: 10

        // FPS Counter for the initial page
        FpsCounter {
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            visible: showFpsCounter
        }

        FolderListModel {
            id: pageModel
            nameFilters: ["*.qml"]
            showDirs: false
            folder: "content"
        }

        ListModel {
            id: categoryModel

            ListElement {
                pagetitle: QT_TR_NOOP("Core and Chrome UI")
                pagesubtitle: QT_TR_NOOP("titlebar, statusbar, dialogs")
                pagesource:"content/CorePage.qml"
            }

            ListElement {
                pagetitle: QT_TR_NOOP("List Item delegates")
                pagesubtitle: QT_TR_NOOP("1-4 line list items, icons, thumbnail, custom items")
                pagesource:"content/ListPage.qml"
            }

            ListElement {
                pagetitle: QT_TR_NOOP("Navigation")
                pagesubtitle: QT_TR_NOOP("page stack, header, toolbar")
                pagesource:"content/NavigationPage.qml"
            }

            ListElement {
                pagetitle: QT_TR_NOOP("Buttons and Controls")
                pagesubtitle: QT_TR_NOOP("buttons, radiobuttons, checkbox")
                pagesource:"content/ButtonsControlsPage.qml"
            }

            ListElement {
                pagetitle: QT_TR_NOOP("Pickers")
                pagesubtitle: QT_TR_NOOP("color, date, time pickers")
                pagesource:"content/PickerPage.qml"
            }
            ListElement {
                pagetitle: QT_TR_NOOP("Input Methods")
                pagesubtitle: QT_TR_NOOP("TextArea, TextField, Virtual Keyboard and input hints")
                pagesource:"content/TextInputPage.qml"
            }

            // N9 showcase: the other modules ported with Mt
            ListElement {
                pagetitle: "Savvy"
                pagesubtitle: "controls from the Savvy UX mockup"
                pagesource: "../pages/SavvyPage.qml"
            }
            ListElement {
                pagetitle: "SPhone"
                pagesubtitle: "an older toolkit on the card"
                pagesource: "../pages/SPhonePage.qml"
            }
            ListElement {
                pagetitle: "Video"
                pagesubtitle: "com.nokia.videocomponent"
                pagesource: "../pages/VideoPage.qml"
            }
            ListElement {
                pagetitle: "Widgets"
                pagesubtitle: "com.nokia.widgets: Nokia's Db Widget Demo, sample data"
                pagesource: "../dbwidgetdemo/dbwidgetdemo.qml"
            }
        }

        ListView {
            id: pageListView
            anchors.fill: parent

            delegate: ListItem {
                id: pageItem
                title: qsTr(pagetitle)
                subtitle: qsTr(pagesubtitle)
                onClicked: {
                    pageStack.push(Qt.resolvedUrl(pagesource).toString())
                }
            }

            model: categoryModel
        }
    }

    Keys.onPressed: {
         if (event.key == Qt.Key_T  && (event.modifiers & Qt.AltModifier)) {
             // invert app theme
             app.theme = !app.theme
             event.accepted = true;
         }
     }
}

