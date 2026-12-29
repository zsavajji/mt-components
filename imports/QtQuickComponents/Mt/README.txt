To use, copy or link to the current Qt directory import folder (or another import path your application uses); 

   ln -s /path/to/MT-UI-devel/imports/QtQuickComponents/Mt $QTDIR/imports/QtQuickComponents/Mt

The appropriate imports are;

   import QtQuickComponents.Mt 1.0 // for components and native plugin
   import QtQuickComponents.Mt.Style 1.0 // for element style extentions

When adding new components add them to the respective qmldir to be made avaialble to the module import
