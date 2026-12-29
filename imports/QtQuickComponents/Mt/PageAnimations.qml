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

/*!
    \qmlclass PageAnimations
    \inherits QtObject
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \brief A \a PageAnimation is used when transitioning between pages
    \since QtQuickComponents.Mt 1.0

    TODO: add docs
*/
QtObject {

    property ToolBarStyle style: ToolBarStyle {}

    property Component pushEnterContentAnimation: SequentialAnimation {
        property Item container
        ScriptAction { script: container.z = 1 }
        PauseAnimation { duration: 200 }
        PropertyAnimation {
            target: container
            property: container.pageY
            from: container.toPageY(0)
            to: container.toPageY(4)
            duration: 50
        }
        PropertyAnimation {
            target: container
            property: container.pageY
            from: container.toPageY(4)
            to: container.toPageY(0)
            easing.type: Easing.OutBounce
            easing.amplitude: 1
            duration: 300
        }
    }

    property Component pushExitContentAnimation: SequentialAnimation {
        property Item container
        ScriptAction { script: container.z = 2 }
        PropertyAnimation {
            target: container
            property: container.pageY
            from: container.toPageY(0)
            to: container.toPageY(container.height)
            easing.type: Easing.InExpo
            duration: 300
        }
    }

    property Component popEnterContentAnimation: SequentialAnimation {
        property Item container
        ScriptAction {
            script: {
                container.z = 2
                container[container.pageX] = container.toPageX(0)
                container[container.pageY] = container.toPageY(container.height)
            }
        }
        PropertyAnimation {
            target: container
            property: container.pageY
            to: container.toPageY(0)
            easing.type: Easing.InExpo
            duration: 500
        }
        PropertyAnimation {
            target: container
            property: container.pageY
            to: container.toPageY(10)
            duration: 50
        }
        PropertyAnimation {
            target: container
            property: container.pageY
            easing.type: Easing.OutBounce
            to: container.toPageY(0)
            duration: 150
        }
    }

    property Component popExitContentAnimation: SequentialAnimation {
        property Item container
        ScriptAction { script: container.z = 1 }
        PauseAnimation { duration: 500 }
    }

    property Component pushEnterReplaceContentAnimation: ParallelAnimation {
        property Item container
        PropertyAnimation {
            target: container
            property: "scale"
            from: 1.5
            to: 1
            easing.type: Easing.InOutExpo
            duration: 500
        }
        PropertyAnimation {
            target: container
            property: "opacity"
            from: 0
            to: 1
            easing.type: Easing.InOutExpo
            duration: 500
        }
    }

    property Component pushExitReplaceContentAnimation: ParallelAnimation {
        property Item container
        PropertyAnimation {
            property: "scale"
            target: container
            to: 0.5
            easing.type: Easing.InOutExpo
            duration: 500
        }
        PropertyAnimation {
            property: "opacity"
            target: container
            to: 0
            easing.type: Easing.InOutExpo
            duration: 500
        }
    }

    property Component landscapeContentAnimation: SequentialAnimation {
        // The strategy we use to enter landscape mode is to rotate the
        // container 90 degrees around the bottom left corner. But then the
        // container will end up drawing its inner contents starting at the bottom
        // left corner, so we translate it back up to where we started. Then we change
        // width and height of the container, which is actually somewhat wrong, since
        // the geometry of the container should not really change, only the coordinate
        // system of its contents. But we need to do it since the pages (and animations)
        // are likely to use parent geometry for its own interal calculations. This
        // also means that containers must not be clipped.
        property Item container
        property Item landscapeTransform: Item {
            // We use a transformation to not interfere with container x and y.
            // But ...sigh... we need to describe the transformation in a dummy
            // item like this for it to work...
            transform: [
                Rotation { origin.x: 0; origin.y: height; angle: 90},
                Translate { x: width-height; y: -height }
            ]
        }
        PropertyAnimation {
            property: "opacity"
            target: container
            to: 0
            duration: 200
        }
        ScriptAction {
            script: {
                if (typeof container.applyOrientation === "function") {
                    container.applyOrientation()
                    container.y = 20
                    return
                }
                container.transform = landscapeTransform.transform
                container.width = container.pageStack.height
                container.height = container.pageStack.width
                container.y = 20
                container.syncPageWithAnimation("landscapeContentAnimation")
            }
        }
        ParallelAnimation{
            PropertyAnimation {
                property: "opacity"
                target: container
                to: 1
                duration: 200
            }
            PropertyAnimation {
                property: "y"
                target: container
                to: 0
                easing.type: Easing.OutBounce
                duration: 300
            }
        }
    }

    property Component portraitContentAnimation: SequentialAnimation {
        property Item container
        PropertyAnimation {
            property: "opacity"
            target: container
            to: 0
            easing.type: Easing.Linear
            duration: 200
        }
        ScriptAction {
            script: {
                container.transform = null
                container.width = container.pageStack.width
                container.height = container.pageStack.height
                container.y = 20
                container.syncPageWithAnimation("portraitContentAnimation")
            }
        }
        ParallelAnimation{
            PropertyAnimation {
                property: "opacity"
                target: container
                to: 1
                duration: 200
            }
            PropertyAnimation {
                property: "y"
                target: container
                to: 0
                easing.type: Easing.OutBounce
                duration: 300
            }
        }
    }

    /**********************************
     * TOOLBAR ANIMATIONS
     **********************************/

    property Component pushEnterToolBarAnimation: SequentialAnimation {
        property Item container
        ScriptAction {
            script: {
                container.z = 3
                container.toolBarOffset = 0
            }
        }
        PauseAnimation { duration: 300 }
        PropertyAnimation {
            property: "toolBarOffset"
            target: container
            to: -style.toolbarHeight
            easing.type: Easing.OutBounce
            easing.amplitude: 0.3
            duration: 300
        }
    }

    property Component pushExitToolBarAnimation: SequentialAnimation {
        property Item container
        ScriptAction { script: container.z = 4 }
        PropertyAnimation {
            property: "toolBarOffset"
            target: container
            to: 0
            easing.type: Easing.InExpo
            duration: 300
        }
    }

    property Component popEnterToolBarAnimation: SequentialAnimation {
        property Item container
        ScriptAction {
            script: {
                container.z = 4
                container.toolBarOffset = 0
            }
        }
        PauseAnimation { duration: 250 }
        PropertyAnimation {
            property: "toolBarOffset"
            target: container
            from: 0
            to: -style.toolbarHeight
            easing.type: Easing.OutBounce
            duration: 450
        }
    }

    property Component popExitToolBarAnimation: SequentialAnimation {
        property Item container
        ScriptAction { script: container.z = 3 }
        PropertyAnimation {
            property: "toolBarOffset"
            target: container
            from: -style.toolbarHeight
            to: 0
            easing.type: Easing.InOutExpo
            duration: 500
        }
    }

    property Component showToolBarAnimation: SequentialAnimation {
        property Item container
        ScriptAction {
            script: {
                container.z = 4
                container.toolBarOffset = 0
            }
        }
        PropertyAnimation {
            property: "toolBarOffset"
            target: container
            from: 0
            to: -style.toolbarHeight
            easing.type: Easing.OutBounce
            duration: 450
        }
        ScriptAction { script: container.syncPageWithAnimation("showToolBarAnimation")  }
    }

    property Component hideToolBarAnimation: SequentialAnimation {
        property Item container
        ScriptAction {
            script: {
                container.z = 3
                container.syncPageWithAnimation("hideToolBarAnimation")
            }
        }
        PropertyAnimation {
            property: "toolBarOffset"
            target: container
            from: -style.toolbarHeight
            to: 0
            easing.type: Easing.InOutExpo
            duration: 500
        }
    }

    property Component pushEnterReplaceToolBarAnimation: popEnterToolBarAnimation
    property Component pushExitReplaceToolBarAnimation: popExitToolBarAnimation
    property Component popEnterReplaceToolBarAnimation: popEnterToolBarAnimation
    property Component popExitReplaceToolBarAnimation: popExitToolBarAnimation
}
