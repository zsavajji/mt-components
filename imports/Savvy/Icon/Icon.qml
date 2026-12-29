import QtQuick 2.0
import 'Clock'

Item {

    id : icon

    /*-----------------------------------------------------------------------------*/

    property string file : ''

    /*-----------------------------------------------------------------------------*/

    Image {
        source : '../images/icons/' + icon.file + '.png'
        width : icon.width
        height : icon.height
        anchors.centerIn : icon
        smooth : true
    }

//    Loader {
//        x : -20
//        y : -20
//        source: icon.file == 'Clock' ? 'Clock/Clock.qml' : ''
//    }

    /*-----------------------------------------------------------------------------*/

    width : 54
    height : 54

}
