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
import "private/ImageProvider.js" as ImageProvider
import "private"

/*!
    \qmlclass QtQuickComponents.Mt::ToolIcon
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \since 1.0

    \brief A clickable icon representing an action or state on the ToolBar or Header.

    A clickable Button-like icon which can have an onClicked handler to execute
    arbitrary code when clicked, and/or an onCheckedChanged handler if it
    is set to checkable, in order to toggle some application behavior on/off.
    It is typically added to a \l{ToolBar} or a \l{Header}.
    The following example shows how to use ToolIcons in both the \l{Header}
    and the \l{ToolBar} of a \l{TabsPage}:

    \qml
    TabsPage {
        id: myPage

        toolbar: ToolBar {
            ToolIcon { iconId: "back"; onClicked: pageStack.pop(); }

            optionMenu: OptionMenu {
                MenuItem { text: "Edit" }
                MenuItem { text: "Delete" }
            }
        }

        header: Header {
            ToolIcon { iconId: "add" }
        }
    }
    \endqml

    Icons naming convention, for example the variants of the "edit" icon:

    Default iconId's which are available for use:
    \list
    \o add
    \o agenda
    \o alarm
    \o albums
    \o applications
    \o attach
    \o back
    \o backspace
    \o cancel
    \o contacts
    \o day
    \o delete
    \o device
    \o dialer
    \o directions
    \o downloads
    \o edit
    \o favorite-off
    \o favorite-on
    \o forward
    \o forwardemail
    \o gallery
    \o games
    \o home
    \o index
    \o info
    \o internetradio
    \o mediacontrol-pause
    \o mediacontrol-play
    \o mediacontrol-previous
    \o mediacontrol-next
    \o messages
    \o month
    \o mute
    \o nearby
    \o options
    \o phone
    \o radio
    \o recent
    \o refresh
    \o repeat-all
    \o repeat-off
    \o repeat-one
    \o reply
    \o save
    \o search
    \o send
    \o settings
    \o share
    \o shuffle
    \o social
    \o stopwatch
    \o timer
    \o windows
    \o world
    \endlist

    \sa ToolBar, ToolBarLayout
*/

Item {
    id: toolIcon

    /*!
        Id of the icon to be used.

        \sa iconSource
    */
    property string iconId

    /*!
        Source path of the icon to be used.  Usually it's better to set the iconId instead,
        if you are using a standard icon, because the standard icons change when the
        button is checked, pressed and released, whereas the icon that you set here
        will stay the same all the time.

        If iconId is set, the iconId property will be used instead.

        \sa iconId
    */
    property url iconSource

    /*!
        If true, then when the icon is in the "up" state (the user is not in
        the act of clicking), the icon will show an "active" variant when
        it is checked, or the "up" variant when it is not checked.
        If false, then the icon has only the "up" and "down" variants,
        with no "active" variant.
    */
    property alias checkable: behavior.checkable

    /*!
        If checkable is true, and checked is also true, then the icon will be
        the "active" variant.  Otherwise, has no effect.
    */
    property alias checked: behavior.checked

    /*!
        \qmlsignal QtQuickComponents.Mt1.0::ToolItem::clicked()

        Signal fired when the component is pressed and then released.
    */
    signal clicked


    /********************** PRIVATE *************************/
    /*!
        \internal
        Platform-specific property to define the style of the icon. Default
        value is \l{ToolIconStyle}.  Note this property is not cross-platform.
    */
    property ToolIconStyle style: ToolIconStyle {}
    /*! \internal */
    property alias platformStyle: toolIcon.style // deprecated (use "style" property)

    width: style.preferredWidth
    height: style.preferredHeight

    /*! \internal */
    property string __internalIconId

    /*! \internal */
    property bool __deprecatedIconId: false
    onIconIdChanged: {
        __deprecatedIconId = (iconId.indexOf(".") != -1)
        __internalIconId = iconId.replace(/-/g, "_")
    }

    ColorizedImage {
        id: iconImage
        property string deprecatedSuffix: behavior.pressed ? ".down" : checked ? ".active" : ".up"
        property string prefix: "qgm_icon_toolbar_"
        property string suffix: ((behavior.pressed || checked) ? "accent" : style.themeString)
        anchors.centerIn: parent
        source: __internalIconId != "" ? ImageProvider.toIconUrl((__deprecatedIconId ? "" : prefix) + __internalIconId + (__deprecatedIconId ? deprecatedSuffix : "_m_" + suffix)) : iconSource
        visible: __internalIconId != "" || iconSource != ""
        smooth: true
        colorizeEnabled: toolIcon.style.colorizeEnabled
    }

    /* XXX: To be removed when deprecated icons are removed */
    Rectangle {
        color: "red"
        opacity: 0.3
        anchors.fill: parent
        visible: __deprecatedIconId
    }
    Text {
        anchors.fill: parent
        text: "old icon"
        visible: __deprecatedIconId
    }

    /* \internal */
    property alias __behavior: behavior
    ButtonBehavior {
        id: behavior
        anchors.fill: parent
        onClicked: parent.clicked()
        DebugRect { objectName: "toolicon_ButtonBehavior" }
    }

    Behavior on opacity {
        NumberAnimation {
            duration: style.fadeOutDuration
        }
    }
}
