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

Page {
    id: scrollPage
    toolBar: commonTools

    Flickable {
        id: flick
        anchors.fill: parent
        contentWidth: parent.width
        contentHeight: textcontent.height
        clip: true

        Label {
            id: textcontent
            width: parent.width
            wrapMode: Text.WrapAtWordBoundaryOrAnywhere
            textFormat: Text.RichText

            text: "<body><style>a { color: "+Theme.accentColor+"; } a:visited { color: "+Theme.accentColor+"; }</style>"

            +"<h2>Subtitle</h2><br>"

            +"<a href='http://en.wikipedia.org/w/index.php?title=Lorem_ipsum&useformat=mobile'>Lorem ipsum</a> dolor sit amet, consectetur adipiscing elit. C"
            +"urabitur dapibus faucibus massa sed eleifend. Curabitur hendreri"
            +"t est non mauris condimentum vitae aliquet urna fermentum.<br>"
            +"<br>Vivamus scelerisque aliquam risus, nec lobortis tellus fauci"
            +"bus at. In in purus velit, at interdum est. Nullam vel tincidunt"
            +"metus. Proin vitae purus nec purus consectetur luctus. Duis sit "
            +"amet velit nisl, sit amet consequat nisl. Nullam eu tincidunt au"
            +"gue. Pellentesque nec mauris erat.<br><br>"
            //: argument is a hex #RRGGBB color
            +qsTr("link color should be %1").arg(Theme.accentColor)
            +"</body>"

            onLinkActivated: {
                console.log("clicked link: " + link);
                Qt.openUrlExternally(link) // N9 port: the phone's browser (xdg-open); it only logged
            }

        }
    }

    ScrollDecorator {
        id: scrollDecorator
        flickableItem: flick
    }
}
