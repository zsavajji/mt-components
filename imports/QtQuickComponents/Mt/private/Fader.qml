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
import QtQuickComponents.Mt.Theme 1.0

// Background dimming
Item {
    id: fader

    property int fadeInDuration: 250
    property int fadeOutDuration: 250

    property int fadeInDelay: 0
    property int fadeOutDelay: 0

    property real fadeLevel: 0.9

    property Item visualParent: null
    property Item originalParent: parent

    anchors {
        fill: parent
        // widen the edges to avoid artefacts during rotation
        topMargin: -1
        rightMargin: -1
        // resize for input panel if defined within ApplicationWindow
        bottomMargin: (parent.objectName == "appWindowContent" ? __inputPanelVisibleHeight : 0) - 1
        leftMargin: -1
    }

    signal privateClicked

    Rectangle {
        id: mask
        anchors.fill: parent
        color: Theme.backgroundColor
    }

    state: 'hidden'

    // eat mouse events
    MouseArea {
        id: mouseEventEater
        anchors.fill: parent
        enabled: fader.state === "visible"
        onClicked: { parent.privateClicked() }
    }

    function findRoot() {
        var next = parent;

        if (next != null) {
            while (next.parent) {
                if (next.objectName == "appWindowContent" ||
                    next.objectName == "windowContent" ) {
                    break
                }

                next = next.parent;
            }
        }
        return next;
    }


    states: [
        State {
            name: "visible"
            PropertyChanges {
                target: mask
                opacity: fader.fadeLevel
            }
        },
        State {
            name: "hidden"
            PropertyChanges {
                target: mask
                opacity: 0.0
            }
        }
    ]

    transitions: [
        Transition {
            from: "hidden"; to: "visible"
            //reparent fader whenever it is going to be visible
            SequentialAnimation {
                ScriptAction {script: {
                        //console.log("=============00=============");
                        // the algorithm works in the following way:
                        // First:  Check if visualParent property is set; if yes, center the fader in visualParent
                        // Second: If not, center inside window content element
                        // Third:  If no window was found, use root window
                        originalParent = fader.parent;
                        if (visualParent != null) {
                            fader.parent = visualParent
                        } else {
                            var root = findRoot();
                            if (root != null) {
                                fader.parent = root;
                            } else {
                               // console.log("Error: Cannot find root");
                            }
                        }
                    }
                }
                PauseAnimation { duration: fadeInDelay }

                NumberAnimation {
                    properties: "opacity"
                    duration: fader.fadeInDuration
                    easing.type: Easing.InQuint;
                }
            }
        },
        Transition {
            from: "visible"; to: "hidden"
            SequentialAnimation {
                PauseAnimation { duration: fadeOutDelay }

                NumberAnimation {
                    properties: "opacity"
                    duration: fader.fadeOutDuration
                    easing.type: Easing.OutQuint;
                }
                ScriptAction {script: {
                        fader.parent = originalParent;
                    }
                }
            }
        }
    ]
}



