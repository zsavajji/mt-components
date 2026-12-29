import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import com.nokia.widgets 1.0

Page {
    id: root

    title: "Single Usage"
    toolBar: commonTools // N9 port: tools, which Mt's Page ignores

    Column {
        id: col
        width: parent.width

        // Using specific components
        ImageLineWidget {
            dataObject: {
                "_type": "com.nokia.mp.content.Image",
                "displayName": "Picture Title",
                "createdDateTime": "2011-04-26T01:26:48.266Z",
                "url": Qt.resolvedUrl("../images/1.png")
            }
            defaultActionsEnabled: false
            onClicked: auto.toggle();

            // N9 port: progressVisible, progressIndeterminate and progress dropped here: the Image
            // widget (a BaseBucketWidget) has no progress bar in this build
        }
        Row {
            id: row
            spacing: 5

            ContactTileWidget {
                dataObject: {
                    "_type": "com.nokia.mp.contacts.Contact",
                    "name": { "firstName": "Randy", "lastName": "McDonald", "displayName": "Randy McDonald" },
                    "emails": [ { "subType": "home", "value": "Randy.McDonald@ovi.com" } ],
                    "phoneNumbers": [ { "subType": "home", "value": "tel:+358407654321" } ],
                    "photoUrl": Qt.resolvedUrl("../images/1.png")
                }
            }

            // Using autodetection
            AutoTileWidget {
                dataObject: { "_type": "CoreObject", "displayName": "Some generic object", "iconUrl": "" }
            }
        }
        AutoLineWidget {
            id: auto
            checkable: true
            dataObject: {
                "_type": "com.nokia.mp.contacts.Contact",
                "name": { "firstName": "Randy"," lastName": "McDonald", "displayName": "Randy McDonald" },
                "emails": [ { "subType": "home", "value": "Randy.McDonald@ovi.com" } ],
                "phoneNumbers": [ { "subType": "home", "value": "tel:+358407654321" } ],
                "photoUrl": ""
            }

            progressVisible: true
            progress: 10
        }
    }

    // Using WidgetFactory
    WidgetFactory { id: widgetFactory }

    Component.onCompleted: {
        // Specifying data directly
//        widgetFactory.getLineWidget(col, {"dataObject": {"_type": "CoreObject", "summary": "Some generic object", "iconUrl": ""}});

        var img = {
            "_type": "com.nokia.mp.content.Image",
            "displayName": "Picture Title",
            "createdDateTime": "2011-04-26T01:26:48.266Z",
            "url": Qt.resolvedUrl("../images/1.png")
        };
        var sms = {
            "_type": "com.nokia.mp.messaging.TextMessage",
            "body": { "preview": "Okay, it just came to my mind that..."},
            "direction": "received",
            "from": [ { "address": "tel:59998877" } ],
        };
        // Assuming that data is an object recieved from JsonDb
        widgetFactory.getTileWidget(row, { "dataObject": img });
        widgetFactory.getLineWidget(col, { "width": col.width - 100, "dataObject": sms });
    }
}
