import QtQuick 2.0
import "PageStack.js" as Core

Item {
    id: pageStack

    property int pageCount : 0
    property Page currentPage

    Item {
        id: content
        clip: true
        anchors.fill: parent

        property bool locked: false
        property real topMargin: !pageStack.currentPage ? 0 : Math.min(pageStack.currentPage.overshoot, 40 * (pageStack.pageCount - 1))
        property real fixedMargin:  0

        onTopMarginChanged: {

            if (content.locked)
                return;

            fixedMargin = topMargin;

            if (content.topMargin < 40 * (pageStack.pageCount - 1))
                Core.reconfigure(content.topMargin);
             else
                Core.displayOpened();

        }
    }

    Component {
        id: pageContainer

        Item {
            id: container
            y: 40
            property Page page

            width: content.width
            height: content.height

            function move(position) {
                container.position = position;
                animation.start();
            }

            property int index: 0
            property string position: "bottom"

            Connections {
                //when: page.stacked
                target:  page
                onMarginChanged: {
                    Core.reconfigure(content.fixedMargin)
                }
            }

            SequentialAnimation {
                id: animation

                ParallelAnimation {

                    NumberAnimation {
                        target: container
                        property: "opacity"
                        duration: 300
                        easing.type: Easing.OutQuart
                        to: {
                            if (container.position == "top")
                                return 1;
                            else if (container.position == "bottom")
                                return 0;
                            else
                                return 1;
                        }
                    }

                    NumberAnimation {
                        target: container
                        property: "y"
                        duration: 300
                        easing.type: Easing.OutQuart

                        to: {
                            if (container.position == "top")
                                return 0;
                            else if (container.position == "bottom")
                                return (container.index * content.topMargin / Math.max(1, pageStack.pageCount - 1)) + 90;
                            else
                                return container.index * content.topMargin / Math.max(1, pageStack.pageCount - 1);
                        }
                    }
                }
                ScriptAction {
                    script: {
                        if (container.position == "bottom")
                            container.destroy();

                        container.page.stacked = (container.position == "middle");
                    }
                }
            }
        }
    }

    function pushPage(component) {
        return Core.push(component);
    }

    function popPage() {
        return Core.pop();
    }

    function setPage(item) {
        return Core.set(item);
    }

    function restore() {
        Core.restore();
    }
}
