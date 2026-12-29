import QtQuick 2.0

GenericKey {
    id: container

    property string keyvalue
    property string shiftvalue
    property string numvalue
    property string altvalue
    property string opt
    property string shiftopt

    Text {
        id: myText
        anchors { verticalCenter: parent.verticalCenter
                horizontalCenter: parent.horizontalCenter }
        text: keyvalue
        color: '#ffffff'
        font.pixelSize: 18
        font.family: "Nokia Pure Text"
    }    
    
    function getKeyValue() {
        var ss = parent.modifierState;
        if (ss == 0) return keyvalue;
        if (ss == 1) return shiftvalue;
        if (ss == 2) return numvalue;
        if (ss == 3) return altvalue ? altvalue : numvalue;
    }

    function getOptValue() {
        var ss = parent.modifierState;
        if (ss == 1) return shiftopt;
    	return opt;
    }

    Connections { 
        target: parent
        onModifierStateChanged: myText.text = getKeyValue()
    }
}
