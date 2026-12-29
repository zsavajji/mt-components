import QtQuick 2.0
import "PageSlider.js" as Core

Item {
    id: pageSlider
    property int pageCount : 0
    property Page currentPage
    //property bool animating : slideAnimation.running
    property int itemWidth: 320
    property int itemHeight: 120
    property bool isBreadcrumb: false

    Item {
        id: content
    }

    Timer {
        id: destroyItem
        interval: 400; running: false; repeat: false
        onTriggered: {
            Core.finalize();
        }
    }

    Component {
        id: pageContainer
        Item {
            property Page page
            width: itemWidth
            height: itemHeight

            Connections {
                target: page
                onNext: {

                    var component = Qt.createComponent(filename);
                    if (component.status == Component.Ready)
                        pageSlider.pushPage(component);
                    else
                        console.log(component.errorString());

                }
                onBack: pageSlider.popPage();
            }
        }
    }

    function getPage(i) {
        return Core.getPage(i);
    }

    function pushPage(component, string) {
        return Core.push(component, string);
    }

    function popPage(value) {
        return Core.pop(value);
    }

    function reorganizeItems(value) {
        return Core.reorganizeItems(value)
    }

}
