TEMPLATE = aux

TARGET_DIR = /opt/mt/imports/com/nokia/widgets

files.files = \
    ApplicationLineWidget.qml \
    ApplicationTileWidget.qml \
    arg.js \
    AutoLineWidget.qml \
    AutoTileWidget.qml \  
    ContactLineWidget.qml \
    ContactTileWidget.qml \
    ConversationLineWidget.qml \    
    DbFunctions.js \
    GenericLineWidget.qml \
    GenericTileWidget.qml \
    icon.png \
    ImageLineWidget.qml \
    ImageTileWidget.qml \
    VideoLineWidget.qml \
    VideoTileWidget.qml \
    info.json \
    JournalLineWidget.qml \
    JournalTileWidget.qml \
    MailMessageLineWidget.qml \
    MailMessageTileWidget.qml \
    MultimediaMessageLineWidget.qml \
    MultimediaMessageTileWidget.qml \
    EventLineWidget.qml \
    EventTileWidget.qml \
    OrganizerTodoLineWidget.qml \
    OrganizerTodoTileWidget.qml \
    PersonViewLineWidget.qml \
    PersonViewTileWidget.qml \
    qmldir \
    README.txt \
    settings.json \
    SubItemsColumn.qml \
    TextMessageLineWidget.qml \
    TextMessageTileWidget.qml \
    UIConstants.js \
    Utils.js \
    WeburlLineWidget.qml \
    WeburlTileWidget.qml \
    WidgetFactory.qml \
    WidgetGridView.qml \
    WidgetListView.qml \
    WidgetPathView.qml
files.path = $$TARGET_DIR/

files_base.files = \
    base/BaseLineWidget.qml \
    base/BaseTileWidget.qml \
    base/BaseBucketWidget.qml \
    base/qmldir
files_base.path = $$TARGET_DIR/base

files_doc.files = \
    
files_doc.path = $$TARGET_DIR/doc

files_doc_config.files = \
    doc/config/macros.qdocconf \
    doc/config/mt-dita.qdocconf \
    doc/config/mt.qdocconf
files_doc_config.path = $$TARGET_DIR/doc/config

files_doc_config_style.files = \
    doc/config/style/developer-meltemi.css \
    doc/config/style/highlighting.css
files_doc_config_style.path = $$TARGET_DIR/doc/config/style

files_doc_src.files = \
    doc/src/index.qdoc \
    doc/src/widgets-index.qdoc \
    doc/src/widgets-using.qdoc
files_doc_src.path = $$TARGET_DIR/doc/src

files_images.files = \
    images/calendar_icon.png \
    images/call_button.png \
    images/cont_card_detail_call.png \
    images/contact.png \
    images/contact_default_bgr.png \
    images/conversation.png \
    images/def_contact_img.png \
    images/generic.png \
    images/image_border.png \
    images/journal.png \
    images/mailMessage.png \
    images/marking.png \
    images/send_email_down.png \
    images/settings.png \
    images/webbrowser.png \
    images/conversation_grey.png \
    images/conversation_blue.png \
    images/conversation_blue_first.png
files_images.path = $$TARGET_DIR/images

files_splitlayout.files = \
    splitlayout/SplitLayout.js \
    splitlayout/SplitLayout.qml
files_splitlayout.path = $$TARGET_DIR/splitlayout

files_unittests.files = \
    unittests/utility.js
files_unittests.path = $$TARGET_DIR/unittests

files_unittests_widgets.files = \
    unittests/widgets/icon.png \
    unittests/widgets/jsondb.js \
    unittests/widgets/JsonDB.qml \
    unittests/widgets/NokiaUtility.qml \
    unittests/widgets/shortcut.png \
    unittests/widgets/startTest.sh \
    unittests/widgets/tst_ApplicationLineWidget.qml \
    unittests/widgets/tst_argjs.qml \
    unittests/widgets/tst_AutoLineWidget.qml \
    unittests/widgets/tst_AutoTileWidget.qml \
    unittests/widgets/tst_BaseLineWidget.qml \
    unittests/widgets/tst_BaseTileWidget.qml \
    unittests/widgets/tst_ContactLineWidget.qml \
    unittests/widgets/tst_ConversationWidget.qml \
    unittests/widgets/tst_DbFunctions.qml \
    unittests/widgets/tst_ImageLineWidget.qml \
    unittests/widgets/tst_MailMessageLineWidget.qml \
    unittests/widgets/tst_MailMessageTileWidget.qml \
    unittests/widgets/tst_OrganizerEvent.qml \
    unittests/widgets/tst_OrganizerTodo.qml \
    unittests/widgets/tst_TextMessageLineWidget.qml \
    unittests/widgets/tst_Utils.qml
files_unittests_widgets.path = $$TARGET_DIR/unittests/widgets


INSTALLS += files files_base files_doc files_doc_config files_doc_config_style files_doc_src files_images files_splitlayout files_unittests files_unittests_widgets

OTHER_FILES += \
    unittests/widgets/tst_TextMessageLineWidget.qml \
    unittests/widgets/tst_ConversationWidget.qml




