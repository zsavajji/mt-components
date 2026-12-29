/*
    An ITUKey represents a single key on a traditional keypad.  It has
    a primary label and a secondary string label which switches depending
    on the parent's modifier state.
 */

import QtQuick 2.0

GenericKey {
    id: container

    property string label
    property string sublabel : ""
    property string altlabel : ""
    property ListModel ring : ListModel {}
    property ListModel shiftring : ListModel {}
    property ListModel altring : ListModel {}

    Text {
        id: myLabel
        anchors { horizontalCenter: parent.horizontalCenter
                  baseline: parent.verticalCenter }
        text: label
        font.pixelSize: 18
        font.weight: Font.DemiBold
        font.family: "Myriad Pro"
        color: "#A1A0A2"
    }    
    
    Text {
        id: mySublabel
        anchors { horizontalCenter: parent.horizontalCenter
                  bottom: parent.bottom; bottomMargin: 2 }
        text: sublabel
        font.pixelSize: 12
        font.weight: Font.DemiBold
        font.family: "Myriad Pro"
        color: "#414042"
    }    

    function getKeyValue(index) {
        var modifier = parent.modifierState;
        if (modifier == 2 && altring && altring.count)
            return altring.get(index % altring.count).value;
        if (modifier == 1 && shiftring && shiftring.count)
            return shiftring.get(index % shiftring.count).value;
        return ring.get(index % ring.count).value;
    }

    states: [
        State {
            name: "alt"
            when: parent.modifierState == 2
            PropertyChanges { target: mySublabel; text: altlabel }
        }
    ]
}