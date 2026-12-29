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

Item {
    id: behavior

    signal clicked
    readonly property bool pressed: mouseArea.pressed && mouseArea.containsMouse
    readonly property alias containsMouse: mouseArea.containsMouse
    property bool checkable: false
    property bool checked: false
    property bool clickToUncheck: true

    onCheckableChanged: { if(!checkable) checked = false }
    MouseArea {
        id: mouseArea
        anchors.fill: parent
        onReleased: {
            if(behavior.pressed && behavior.enabled) { // No click if release outside area
                var wasChecked = behavior.checked;
                if(behavior.checkable) {
                    if (behavior.clickToUncheck)
                        behavior.checked = !behavior.checked;
                    else if (!behavior.checked)
                        behavior.checked = true
                }

                // Emit clicked signal if the button was unchecked and now is checked, or both on checked and unchecked
                if (!wasChecked || behavior.clickToUncheck) {
                    behavior.clicked();
                }
            }
        }
        onClicked: { }
    }
}
