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
import QtQuickComponents.Mt.Theme 1.0
import "Style"
import "private/ImageProvider.js" as ImageProvider
import "private"            // StatusBar
import "shadereffects"
import "private/ObjectDump.js" as ObjectDump

/*!
    \qmlclass ApplicationWindow
    \inherits Window
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup core-and-chrome
    \brief ApplicationWindow is the entry-point of your App
    \since QtQuickComponents.Mt 1.0

    ApplicationWindow is a convenience element that should be used as the
    outermost element in your App. It provides API's that control
    various parts of application chrome, look and feel and initialization
    of the navigation model. As it inherits \l Window, it is also the primary
    element to use for controlling Orientation in your App.

    \qml
    import QtQuickComponents.Mt 1.0

    ApplicationWindow {
       id: app

       initialPage: firstPage

       Page {
          id: firstPage

          Label {
             text: "My first App"
          }
       }
    }
    \endqml
*/


Window {
    id: window
    objectName: "ApplicationWindow"

    /*!
      Control visibility of the StatusBar. This applies for the whole application, not
      only individual pages. This will also affect the geometry of the content
      area.

      Set to \c true by default.
    */
    property bool showStatusBar: windowProperties.statusBarEnabled

    /*!
      \deprecated

      Use ToolBar.showToolBar instead.
    */
    property bool showToolBar: true

    /*!
      \deprecated

      Use ToolBar.translucent instead.
    */
    property bool translucentToolBar: false

    /*!
      Control wether the content area has rounded black corners, or wether the
      content reaches the corner pixels of the content area.

      Set to \c true by default.
    */
    property bool showRoundedCorners: true

    /*!
      The first \l Page that should be displayed when the application starts. The page
      will automatically gets pushed to \l{ApplicationWindow::pageStack}{pageStack}
      when the window is created.
    */
    property variant initialPage

    /*!
      The PageStack used to handle the navigation hierarchy in your Application.

      \sa PageStack
    */
    property alias pageStack: stack

    /*! \internal */
    property ApplicationWindowStyle style: ApplicationWindowStyle {}
    /*! \internal */
    property alias platformStyle: window.style // deprecated (use "style" property)

    /*!
      The application icon

      \deprecated
    */
    property Item appIcon: null

    /*!
      \deprecated

      Use Page.resizeContentForInputPanel instead.
    */
    property bool resizeContentForInputPanel: true

    /*!
      The statusBar container for your App

      \internal
    */
    property alias statusBar: statusBar

    /*!
      The content area of your \l ApplicationWindow. This is an alias to an item
      inside the UI hierarchy of the \l ApplicationWindow and is the default
      property to enforce assignment of new items to be inside the hierarchy and
      not immediately following \l ApplicationWindow.

      \internal
    */
    default property alias data: windowContent.data

    /*! \internal */
    property alias verticalExpander: verticalExpander

    /*! \internal */
    // ponytail: 0 (Meltemi's own input panel, private/inputpanel.qml, is gone; the N9's keyboard
    // overlays the app). Map Qt.inputMethod.keyboardRectangle here when pages must resize for it.
    property real __inputPanelVisibleHeight: 0

    /*!
      Class like identifier for the \l ApplicationWindow. JavaScript method hasOwnProperty is handy
      when finding \l ApplicationWindow from the tree.

      \internal
    */
    property string __applicationWindowType

    /*! \internal */
    SharedProperties {
        id: __applicationProperties
        group: "QtQuickComponents.Mt.Application"
    }

    // [Theme.Light | Theme.Dark]
    // XXX temporary workaround for single process environment
    /*!
      The theme mode of the App. This can be set to one of;
      \list
      \o \l Theme.Dark - Dark background, light foreground
      \o \l Theme.Light - Light background, dark foreground
      \endlist
    */
    property int theme: Theme.Light // Theme.mode
    // cannot alias module API property (QTBUG-21420)
    /*! \internal */
    onThemeChanged: Theme.mode = theme

    /*! \internal */
    onShowStatusBarChanged: {
        windowProperties.statusBarEnabled = showStatusBar
    }
    Connections {
        target: window.windowProperties
        /*! \internal */
        onStatusBarEnabledChanged: {
            showStatusBar = window.windowProperties.statusBarEnabled
        }
    }

    Rectangle {
        anchors.fill: parent
        color: style.backgroundColor
        visible: style.backgroundColor != "transparent"
    }

    Item {
        id: windowContent
        // pop-ups search for "appWindowContent" when reparenting:
        objectName: "appWindowContent"
        anchors { top: showStatusBar ? statusBar.bottom : parent.top;
                    left: parent.left; right: parent.right; bottom: parent.bottom; }

        PageStack {
            id: stack
            anchors.fill: parent
            animations: PageAnimations {}
        }

        VerticalExpander {
            id: verticalExpander
            source: stack
            // This will desaturate everything outside the cut.
            // But, we can't do that until there is a feature to omit desaturation
            // in one area: the OptionMenu icon in this case, which is accented.
            //~ outerDesaturation: visible ? 1.0 : 0.0
            //~ Behavior on outerDesaturation {
                //~ NumberAnimation { duration: 500 }
            //~ }
        }
    }

    StatusBar {
        id: statusBar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        visible: false
    }

    Image {
        source: ImageProvider.toImageUrl("qgm_corners_topleft")
        anchors.left: parent.left
        anchors.top: statusBar.bottom
        visible: window.showRoundedCorners
    }

    Image {
        source: ImageProvider.toImageUrl("qgm_corners_topright")
        anchors.right: parent.right
        anchors.top: statusBar.bottom
        visible: window.showRoundedCorners
    }
    Image {
        source: ImageProvider.toImageUrl("qgm_corners_bottomleft")
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        visible: window.showRoundedCorners
    }

    Image {
        source: ImageProvider.toImageUrl("qgm_corners_bottomright")
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        visible: window.showRoundedCorners
    }

    Component.onCompleted: {
        __applicationProperties.set("window", window)
        if (initialPage) pageStack.push(initialPage);
    }

    DeprecationWarning {
        target: window
        propertyName: "showToolBar"
        value: true
        message: "ApplicationWindow.showToolbar is deprecated. Access Page.toolBar instead."
        /*! \internal */
        onValueChanged: {
            if (pageStack.currentPage && pageStack.currentPage.toolBar)
                pageStack.currentPage.toolBar.showToolBar = value
        }
    }

    DeprecationWarning {
        target: window
        propertyName: "translucentToolBar"
        value: false
        message: "ApplicationWindow.translucentToolbar is deprecated. Access Page.toolBar instead."
        /*! \internal */
        onValueChanged: {
            if (pageStack.currentPage && pageStack.currentPage.toolBar)
                pageStack.currentPage.toolBar.translucent = value
        }
    }

    DeprecationWarning {
        target: window
        propertyName: "resizeContentForInputPanel"
        value: true
        message: "ApplicationWindow.resizeContentForInputPanel is deprecated. Use Page.resizeContentForInputPanel instead."
        /*! \internal */
        onValueChanged: {
            if (pageStack.currentPage)
                pageStack.currentPage.resizeContentForInputPanel = value
        }
    }

    /* debugging utility, uncomment if needed
    function dump() {
        ObjectDump.dump(this);
    }
    */
}
