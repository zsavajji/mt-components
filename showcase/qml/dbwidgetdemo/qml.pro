TEMPLATE = aux

TARGET_DIR = /opt/mt/applications/dbwidgetdemo

files.files = \
    dbwidgetdemo.qml \
    dbwidgetdemo.qmlproject.user.2.3pre1 \
    mms_content1.txt \
    icon.png \
    info.json \
    settings.json
files.path = $$TARGET_DIR/

files_content.files = \
    content/GridViewPage.qml \
    content/ListViewPage.qml \
    content/PathViewPage.qml \
    content/SingleViewPage.qml \
    content/GeneratorUtil.js \
    content/utils.js
files_content.path = $$TARGET_DIR/content

files_images.files = \
    images/1.png \
    images/10.png \
    images/2.png \
    images/3.png \
    images/4.png \
    images/5.png \
    images/6.png \
    images/7.png \
    images/8.png \
    images/9.png \
    images/demo.png \
    images/face0.png \
    images/face1.png \
    images/calendar_icon.png \
    images/test.avi
files_images.path = $$TARGET_DIR/images


INSTALLS += files files_content files_images
