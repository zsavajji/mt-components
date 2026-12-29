#!/usr/bin/env bash
# Phase 0, run once: copy the sources from the Meltemi card into this tree, unchanged.
# Every later change is an edit, so `diff -r` against the card shows the whole port.
set -euo pipefail
HERE=$(cd "$(dirname "$0")/.." && pwd)
CARD=${CARD:-$HOME/projects/nokia-meltemi/meltemi-11w49a}
MT=$CARD/opt/mt
SAVVY=$CARD/home/meltemi/SavvyQml2
cp_tree() { # src dst
    mkdir -p "$2"
    rsync -a --exclude='._*' --exclude=.thumb --exclude=.DS_Store --exclude=unittests \
        --exclude='*.so' --exclude=plugins.qmltypes "$1/" "$2/"
}
cp_tree "$MT/imports/QtQuickComponents/Mt" "$HERE/imports/QtQuickComponents/Mt"
cp_tree "$MT/imports/SPhone" "$HERE/imports/SPhone"
cp_tree "$MT/imports/com/nokia/videocomponent" "$HERE/imports/com/nokia/videocomponent"
cp_tree "$MT/imports/com/nokia/widgets" "$HERE/imports/com/nokia/widgets"
cp_tree "$MT/applications/widgetgallery" "$HERE/showcase/qml/widgetgallery"
cp_tree "$MT/applications/dbwidgetdemo" "$HERE/showcase/qml/dbwidgetdemo"
for d in Components Stack Transitions Icon Fonts Applications/Application/components; do
    cp_tree "$SAVVY/$d" "$HERE/imports/Savvy/$d"
done
# PageSlider and its Page live next to components/, not in it.
cp "$SAVVY/Applications/Application/PageSlider.qml" "$SAVVY/Applications/Application/PageSlider.js" \
    "$SAVVY/Applications/Application/Page.qml" "$HERE/imports/Savvy/Applications/Application/"
# The clock icon's images (Icon/Clock/Clock.qml: ../../images/icons/...)
mkdir -p "$HERE/imports/Savvy/images/icons"
cp "$SAVVY/images/icons/Clock.png" "$HERE/imports/Savvy/images/icons/"
cp_tree "$SAVVY/images/icons/Clock" "$HERE/imports/Savvy/images/icons/Clock"
