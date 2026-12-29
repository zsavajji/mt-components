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

Page {
    id:chromePage
    title: qsTr("Chrome control")
    toolBar: commonTools

    property bool customBackgroundColor: false

    style: PageStyle {
        id: pageStyle
        backgroundColor: customBackgroundColor ?
                             (Theme.mode===Theme.Light ?
                                  Qt.lighter(Theme.accentColor) :
                                  Qt.darker(Theme.accentColor) ) :
                             Theme.backgroundColor
    }

    Column {
        anchors.top: parent.top
        width: parent.width
        spacing:15

        Label { text: qsTr("App wide"); width: parent.width }
        Button {
            text: qsTr("Toggle StatusBar")
            checkable: true
            checked: app.showStatusBar;
            onCheckedChanged: app.showStatusBar=checked;
        }
        Button {
            text:  qsTr("Rounded corners")
            checkable: true
            checked: app.showRoundedCorners
            onCheckedChanged:  app.showRoundedCorners=checked
        }

        Label { text: qsTr("Page local"); width: parent.width }
        Button {
            text: qsTr("Toggle ToolBar")
            checkable: true
            checked: chromePage.toolBar.showToolBar;
            onCheckedChanged: chromePage.toolBar.showToolBar = checked;
        }
        Button {
            text:  qsTr("Translucent ToolBar")
            checkable: true
            checked: chromePage.toolBar.translucent
            onCheckedChanged: chromePage.toolBar.translucent = checked
        }
        Button {
            text:  qsTr("Custom background color")
            checkable: true
            checked: chromePage.customBackgroundColor
            onCheckedChanged: chromePage.customBackgroundColor = checked
        }

        // Orientation not yet working
//        Button {
//            text:  qsTrId("Orientation in Portrait")
//            checkable: true
//            checked: app.inPortrait
//            onCheckedChanged:  app.setOrientation(app.inPortrait ? 0 : 1)
//        }
    }

}
