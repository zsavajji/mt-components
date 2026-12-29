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
import "private"        // ScrollDecoratorSizer

/*!
    \qmlclass ScrollDecorator
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup buttons-and-controls
    \since QtQuickComponents.Mt 1.0

    \brief Provides a visual indicator for a \l{http://doc.qt.nokia.com/latest/qml-flickable.html}{Flickable} component to
    show the size relationship between the visible and complete contents.

    When the content size is larger than a \l{http://doc.qt.nokia.com/latest/qml-flickable.html}{Flickable} component, it is
    often helpful to have some indication of where you are. For example,
    if you are navigating a long list, the scroll decorator will indicate
    how far down the list you have scrolled. The ScrollDecorator provides
    a simple way of adding this kind of indicator to a \l{http://doc.qt.nokia.com/latest/qml-flickable.html}{Flickable} component.

    ScrollDecorators can be used with \l{http://doc.qt.nokia.com/latest/qml-flickable.html}{Flickable} components as well as
    Flickable- derived components, such as \l{http://doc.qt.nokia.com/latest/qml-listview.html}{ListView}
    and \l{http://doc.qt.nokia.com/latest/qml-gridview.html}{GridView}.
    The scroll decorator is generally only shown when the view is being
    scrolled.

    \section1 Using a Scroll Decorator

    A ScrollDecorator needs to be a sibling of the \l{http://doc.qt.nokia.com/latest/qml-flickable.html}{Flickable} item that it is
    to be attached to. It will be implicitly anchored to that flickable so there
    is no need to do any further connecting yourself. The following code snippet
    gives an example of a scroll decorator attached to a list.

    \qml
    Page {
        ListView {
            id: listView
            anchors.fill: parent
            model: listModel
            delegate: listDelegate
        }

        ScrollDecorator {
            flickableItem: listView
        }
    }
    \endqml

    \image TODO_screenshot_scrolldecorator.png
*/

Item {
    id: root

    /*!
        \qmlproperty Flickable QtQuickComponents.Mt1.0::ScrollDecorator::flickableItem

        The Flickable component that the scroll decorator is attached to.
    */
    property Item flickableItem


    /********************** PRIVATE *************************/
    /*! \internal */
    property ScrollDecoratorStyle style: ScrollDecoratorStyle {}
    /*! \internal */
    property alias platformStyle: root.style // deprecated (use "style" property)

    /*! \internal */
    property bool __hasPageWidth : false
    /*! \internal */
    property bool __hasPageHeight: false
    /*! \internal */
    property Item __page
    /*! \internal */
    property int __pageHeaderBaseHeight: 0

    /*! \internal */
    property int __minIndicatorSize: 40
    /*! \internal */
    property int __hideTimeout: 500

    /*! \internal */
    property bool __alwaysShowIndicator: false

    /*! \internal */
    function __updatePageMargin() {
        __resetPageMargin();
        if (!flickableItem)
            return
        var p = flickableItem.parent
        while (p) {
            if (p.hasOwnProperty("__isPage")) {
                // we are removing page content margins in case the scrolldecorator
                // has the width/height of the whole page contents
                __hasPageHeight = Qt.binding(function() { return p.height - p.contentTopMargin - p.contentBottomMargin == flickableItem.height })
                __hasPageWidth =
                    Qt.binding(function() { return p.width - p.contentLeftMargin - p.contentRightMargin == flickableItem.width })
                __page = p
                return;
            } else {
                p = p.parent;
            }
        }
    }

    /*! \internal */
    function __resetPageMargin() {
        __hasPageWidth = false;
        __hasPageHeight = false;
        __page = null;
        __pageHeaderBaseHeight = 0;
    }

    /*!
      When the flickable item changes, ScrollDecorator will update the page
      margins, depending on margins set on parent \l Page element(s).
      */
    onFlickableItemChanged: __updatePageMargin()

    Component.onCompleted: {
        if (__page && __page.header) {
            // checking if the header is a HeaderGroup and extracting the baseHeight
            if (__page.header.hasOwnProperty("baseHeight"))
                __pageHeaderBaseHeight = __page.header.baseHeight
        }
    }

    QtObject {
        id: privateApi
        function canFlick(direction) {
            return flickableItem.flickableDirection==direction || flickableItem.flickableDirection==Flickable.HorizontalAndVerticalFlick;
        }
    }

    // Private stuff
    anchors.fill: flickableItem

    Timer {
        // Hack to have the indicators flash when the view is shown the first time.
        // Ideally we would wait until the Flickable is complete, but it doesn't look
        // possible given the current limitations of QML.
        interval: 100
        running: true
        repeat: false
        onTriggered: {
            if (verticalIndicator.shouldShow) {
                verticalIndicator.state = "visible";
                verticalIndicator.state = "";
            }
            if (horizontalIndicator.shouldShow) {
                horizontalIndicator.state = "visible";
                horizontalIndicator.state = "";
            }
        }
    }

    ScrollDecoratorSizer {
        id: verticalSizer
        positionRatio: flickableItem ? (flickableItem.contentY + __pageHeaderBaseHeight) / flickableItem.contentHeight : 0
        sizeRatio: flickableItem ? (flickableItem.height - __pageHeaderBaseHeight) / flickableItem.contentHeight : 0
        maxPosition: flickableItem ? verticalIndicator.height : 0
        minSize: __minIndicatorSize
    }

    ScrollDecoratorSizer {
        id: horizontalSizer
        positionRatio: flickableItem ? flickableItem.visibleArea.xPosition : 0
        sizeRatio: flickableItem ? flickableItem.visibleArea.widthRatio : 0
        maxPosition: flickableItem ? horizontalIndicator.width : 0
        minSize: __minIndicatorSize
    }

    Item {
        id: verticalIndicator
        property bool shouldShow: flickableItem != null && ((privateApi.canFlick(Flickable.VerticalFlick)) || (flickableItem.height > 0 && flickableItem.contentHeight > flickableItem.height))
        opacity: 0
        anchors.right: parent.right
        anchors.rightMargin: style.margins - (__hasPageWidth ? __page.contentRightMargin : 0)
        anchors.top: parent.top
        anchors.topMargin: style.margins + (__hasPageHeight ? - __page.contentTopMargin + (__page.header ? __page.header.height + __page.header.y : 0) : 0)
        anchors.bottom: parent.bottom
        anchors.bottomMargin: style.margins - (__hasPageWidth ? __page.contentBottomMargin : 0)

        Rectangle {
           anchors.right: parent.right
           y: verticalSizer.position
           height: verticalSizer.size
           width: style.sliderWidth
           color: style.sliderColor
           opacity: style.sliderOpacity
           radius: style.sliderRadius
        }

        states: State {
            name: "visible"
            when: verticalIndicator.shouldShow && (__alwaysShowIndicator || flickableItem.moving)
            PropertyChanges {
                target: verticalIndicator
                opacity: 1
            }
        }

        transitions: Transition {
            from: "visible"; to: ""
            NumberAnimation {
                properties: "opacity"
                duration: root.__hideTimeout
            }
        }
    }

    Item {
        id: horizontalIndicator
        property bool shouldShow: flickableItem != null && ((privateApi.canFlick(Flickable.HorizontalFlick)) || (flickableItem.width > 0 && flickableItem.contentWidth > flickableItem.width))
        opacity: 0
        anchors.bottom: parent.bottom
        anchors.bottomMargin: style.margins - (__hasPageHeight  ? __page.contentBottomMargin : 0)
        anchors.right: parent.right
        anchors.rightMargin: style.margins - (__hasPageHeight  ? __page.contentRightMargin : 0)
        anchors.left: parent.left
        anchors.leftMargin: style.margins - (__hasPageHeight  ? __page.contentLeftMargin : 0)

        Rectangle {
            anchors.bottom: parent.bottom
            x: horizontalSizer.position
            width: horizontalSizer.size
            height: style.sliderHeight
            color: style.sliderColor
            opacity: style.sliderOpacity
            radius: style.sliderRadius
        }

        states: State {
            name: "visible"
            when: horizontalIndicator.shouldShow && (__alwaysShowIndicator || flickableItem.moving)
            PropertyChanges {
                target: horizontalIndicator
                opacity: 1
            }
        }

        transitions: Transition {
            from: "visible"; to: ""
            NumberAnimation {
                properties: "opacity"
                duration: root.__hideTimeout
            }
        }
    }
}

