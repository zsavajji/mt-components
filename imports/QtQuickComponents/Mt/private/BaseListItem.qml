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
// can't import .., causes assert
//import ".."

Item {
    id: labels

    property string title: "Item"
    property string subtitle
    property string text
    property string moreText

    property ListItemStyle style
    property real anchorOffset: 0

    property bool onlyTitleVisible: subtitle === "" && text === "" && moreText === ""

    implicitHeight: moreText !== "" ? (anchorOffset + 3 * labels.style.subtitleHeight) :
                    text !== "" ? (anchorOffset + 2 * labels.style.subtitleHeight) :
                    subtitle !== "" ? (anchorOffset + labels.style.subtitleHeight) : (anchorOffset + 9)

    // QTBUG-22399: anchors are overriden in List*Item
    // anchors {
    //     top: parent.top; topMargin: style.textTopMargin
    //     left: parent.left; leftMargin: style.textLeftMargin
    //     right: parent.right; rightMargin: style.textRightMargin
    // }

    Label {
        id: titleItem
        text: title
        font {
            weight: labels.style.titleWeight
            pixelSize: labels.style.titleSize
        }
        anchors {
            left: parent.left
            right: parent.right
            baseline: parent.top
            baselineOffset: parent.anchorOffset
        }

        elide: Text.ElideRight
        color: labels.style.titleColor

        ListItemSmallText {
            id: subtitleItem
            text: labels.subtitle
            style: labels.style
            anchors.leftMargin: 1 // Fixes slight misalignement with title label
            color: labels.text ? labels.style.subtitleColor : labels.style.textColor

            ListItemSmallText {
                id: textItem
                text: labels.text
                style: labels.style

                ListItemSmallText {
                    id: moreTextItem
                    text: labels.moreText
                    style: labels.style
                    //DebugRect{objectName: "moreTextItem"; color:"transparent"; anchors.bottom: parent.baseline}
                }
                //DebugRect{objectName: "textItem"; color:"transparent"; anchors.bottom: parent.baseline}
            }
            //DebugRect{objectName: "subtitleItem"; color:"transparent"; anchors.bottom: parent.baseline}
        }
        //DebugRect{objectName: "titleItem"; color:"transparent"; anchors.bottom: parent.baseline}
    }
}
