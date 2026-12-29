TEMPLATE = aux

TARGET_DIR = /opt/mt/applications/widgetgallery

files.files = \
    FpsCounter.qml \
    icon.png \
    info.json \
    settings.json \
    widgetgallery.qml
files.path = $$TARGET_DIR/

files_content.files = \
    content/ButtonsControlsPage.qml \
    content/CorePage.qml \
    content/PickerPage.qml \
    content/ListPage.qml \
    content/NavigationPage.qml \
    content/NotImplemented.qml \
    content/TextInputPage.qml \
    content/utils.js
files_content.path = $$TARGET_DIR/content

files_content_buttonscontrols.files = \
    content/buttonscontrols/Buttons.qml \
    content/buttonscontrols/CheckBoxes.qml \
    content/buttonscontrols/ProgressBars.qml \
    content/buttonscontrols/RadioButtons.qml \
    content/buttonscontrols/Sliders.qml \
    content/buttonscontrols/Switches.qml
files_content_buttonscontrols.path = $$TARGET_DIR/content/buttonscontrols

files_content_core.files = \
    content/core/ChromePage.qml \
    content/core/DebugPage.qml \
    content/core/Dialogs.qml \
    content/core/ScrollPage.qml \
    content/core/TextPage.qml \
    content/core/Theme.qml
files_content_core.path = $$TARGET_DIR/content/core

files_content_pickers.files = \
    content/pickers/calendarViewPage-data.ics \
    content/pickers/CalendarViewPage.qml \
    content/pickers/ColorPickerItemPage.qml \
    content/pickers/ColorPickerPage.qml \
    content/pickers/ContactPickerPage.qml \
    content/pickers/DatePickerPage.qml \
    content/pickers/TimeDisplay.qml \
    content/pickers/TimePickerItemPage.qml \
    content/pickers/TimePickerPage.qml \
    content/pickers/UnitPickerItemPage.qml \
    content/pickers/UnitPickerPage.qml \
    content/pickers/UnitPickerSettings.qml
files_content_pickers.path = $$TARGET_DIR/content/pickers

files_content_lists.files = \
    content/lists/Lines.qml
files_content_lists.path = $$TARGET_DIR/content/lists

files_content_navigation.files = \
    content/navigation/BottomBar.qml \
    content/navigation/Dialler.qml \
    content/navigation/DuelingFilters.qml \
    content/navigation/HeaderPage.qml \
    content/navigation/HeaderPageWithTabs.qml \
    content/navigation/SearchUpdateGridViewPage.qml \
    content/navigation/SearchUpdateListViewPage.qml \
    content/navigation/TabBar.qml \
    content/navigation/TabPage.qml \
    content/navigation/TestViewHeader.qml \
    content/navigation/ToolBar.qml
files_content_navigation.path = $$TARGET_DIR/content/navigation

files_content_obsolete.files = \
    content/obsolete/MiscPage.qml \
    content/obsolete/ScrollDecoratorPage.qml
files_content_obsolete.path = $$TARGET_DIR/content/obsolete

files_content_textinputs.files = \
    content/textinputs/InputHints.qml \
    content/textinputs/InputPanelAttributes.qml \
    content/textinputs/TextAreas.qml \
    content/textinputs/TextFields.qml
files_content_textinputs.path = $$TARGET_DIR/content/textinputs

files_content_textinputs_images.files = \
    content/textinputs/images/next.png
files_content_textinputs_images.path = $$TARGET_DIR/content/textinputs/images

files_i18n.files = \
    i18n/widgetgallery-texts_de_DE.ts \
    i18n/widgetgallery-texts_de_DE.qm \
    i18n/widgetgallery-texts_en_GB.ts \
    i18n/widgetgallery-texts_en_GB.qm \
    i18n/widgetgallery-texts_nb_NO.ts \
    i18n/widgetgallery-texts_nb_NO.qm

files_i18n.path = $$TARGET_DIR/i18n

TRANSLATIONS = i18n/widgetgallery-texts_de_DE.ts \
               i18n/widgetgallery-texts_en_GB.ts \
               i18n/widgetgallery-texts_nb_NO.ts

files_images.files = \
    images/bubble.png \
    images/button-icon.png \
    images/contacts.png \
    images/dialler.png \
    images/search-pressed.png \
    images/search.png \
    images/settings.png \
    images/squircle.png \
    images/thumbnail.png
files_images.path = $$TARGET_DIR/images

INSTALLS += files files_content files_content_buttonscontrols files_content_core files_content_pickers files_content_lists files_content_navigation files_content_obsolete files_content_textinputs files_content_textinputs_images files_i18n files_images
