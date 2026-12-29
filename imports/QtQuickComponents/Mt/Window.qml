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

/*!
    \qmlclass Window
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup core-and-chrome
    \brief An element for accessing window state and geometry
    \since QtQuickComponents.Mt 1.0


  Window provides access to information about geometrical properties of your
  App and allows accessing and modifying information about Orientation. This is
  primarily done via the \l ApplicationWindow element, which inherits Window.

  \qml
  import QtQuickComponents.Mt 1.0

  ApplicationWindow {
     id: app

     initialPage: orientationStatus

     Page {
        id: orientationStatus
        Label {
           text: "Orientation is " + app.inPortrait?"Portrait":"Landscape"
        }
     }
  }
  \endqml
*/

Item {
    id: root
    width: __screen.width
    height: __screen.height

    Screen {
        id: __screen

    }

    /*!
      \internal

      The Screen item provides access to screen geometry information

      \sa Screen
    */
    property alias screen:__screen

    /*! \internal */
    property bool __isWindow: true

    /*!
      The default content property ensures items declared inside \l Window are
      reparented to the appropriate place in the window hiearchy
    */
    default property alias content: windowContent.data

    /*!
      Set to true when \l Window is in Portrait.

      Read-Only
    */
    property bool inPortrait: screen.currentOrientation == Qt.PortraitOrientation || screen.currentOrientation == Qt.InvertedPortraitOrientation

    /*!
      The WindowProperties element provides information about supported
      orientations and geometrical changes.
    */
    property variant windowProperties: __screen.windowProperties

    /*!
      Supported orientations communicate which orientations the Application will
      respond to when the device is turned.
    */
    property alias supportedOrientations: __screen.allowedOrientations

    /*!
      Sets the current orientation of Window. Setting an orientation enum which
      is not supported will be ignored.

      \internal
      \sa supportedOrientations
    */
    function setOrientation(orientation) {
        if (orientation == Qt.PortraitOrientation) {
            window.state = ""
        } else if (orientation == Qt.LandscapeOrientation) {
            window.state = "landscape"
        } else if (orientation == Qt.InvertedPortraitOrientation) {
            window.state = "portraitInverted"
        } else if (orientation == Qt.InvertedLandscapeOrientation) {
            window.state = "landscapeInverted"
        }
    }

    Item {
        id: window
        focus: true
        x: screen.currentGeometryX
        y: screen.currentGeometryY
        width: screen.currentGeometryWidth
        height: screen.currentGeometryHeight
        transformOrigin: Item.TopLeft

        Item {
            id: windowContent
            anchors.fill: parent
            objectName: "windowContent"
            clip: true
        }

        states: [
            // Portrait is handled by the default state
            State {
                name: "landscape"
                PropertyChanges {
                    target: window
                    rotation: 90
                    width: screen.currentGeometryWidth
                    height: screen.currentGeometryHeight
                    x: screen.currentGeometryHeight
                    y: screen.currentGeometryX
                }
            },
            State {
                name: "landscapeInverted"
                PropertyChanges {
                    target: window
                    rotation: -90
                    width: screen.currentGeometryWidth
                    height: screen.currentGeometryHeight
                    x: screen.currentGeometryY
                    y: screen.currentGeometryWidth
                }
            },
            State {
                name: "portraitInverted"
                PropertyChanges {
                    target: window
                    rotation: 180
                    x: screen.currentGeometryHeight
                    y: screen.currentGeometryWidth
                    width: screen.currentGeometryWidth
                    height: screen.currentGeometryHeight
                }
            }
        ]
    }
}
