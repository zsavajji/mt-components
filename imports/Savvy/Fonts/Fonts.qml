import QtQuick 2.0

Item {

    id : fonts

    property string meltemi: "yooooooooooo"
    property alias regular: regular2
    property alias light: light2
    property alias bold: bold2

    /*-----------------------------------------------------------------------------*/
//    QtObject {
//        id: regular2
//        property string name: "Nokia Pure Text"
//    }

//    QtObject {
//        id: light2
//        property string name : "Nokia Pure Text"
//    }

//    QtObject {
//        id: bold2
//        property string name : "Nokia Pure Text"
//    }
    /*-----------------------------------------------------------------------------*/

//    FontLoader { id : regular2; source : 'simhei.ttf' }
    FontLoader { id : regular2; source : 'NokiaPure.ttf' }
    FontLoader { id : light2; source : 'NokiaPureLight.ttf' }
    FontLoader { id : bold2; source : 'NokiaPureBold.ttf' }

    /*-----------------------------------------------------------------------------*/

}
