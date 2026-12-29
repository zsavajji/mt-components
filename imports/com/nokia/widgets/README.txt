To use, copy or link to the current Qt directory import folder (or another import path your application uses); 

   ln -s /path/to/MT-UI-devel/widgets $QTDIR/imports/com/nokia/widgets

The appropriate imports are;

   import com.nokia.widgets 1.0 // for widgets

When adding new components add them to the respective qmldir to be made avaialble to the module import
