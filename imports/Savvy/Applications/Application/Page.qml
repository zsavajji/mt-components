import QtQuick 2.0

Item {
    id: page

    signal back();
    signal next(string filename);

    signal leave()      // to go to child page
    signal returnTo()   // from child page
    signal open()       // from parent page
    signal close()      // and go to parent page

//    onOpen: print('open')
//    onClose: print('close')
//    onLeave: print('leave')
//    onReturnTo: print('return')

    width: parent != null ? parent.width : 0
    height: parent != null ? parent.height : 0
    opacity:  0
    scale:  0.8

    Behavior on opacity {
        NumberAnimation {
            duration: 300
            easing.type: Easing.OutQuart
        }
    }

    Behavior on scale {
        NumberAnimation {
            duration: 300
            easing.type: Easing.OutQuart
        }
    }
}
