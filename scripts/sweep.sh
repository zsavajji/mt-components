#!/usr/bin/env bash
# Open each gallery page in the showcase (--page), save its log and a screenshot in shots/sweep/.
#   scripts/sweep.sh [page.qml...]   default: every page the gallery links to
set -uo pipefail
cd "$(dirname "$0")/.."
pages=("$@")
if [ ${#pages[@]} = 0 ]; then
    g=showcase/qml/widgetgallery
    pages=($(grep -rhoE 'pagesource: *"[^"]+"' $g/content/*.qml | sed 's/.*"\(.*\)"/content\/\1/')
           $(cd $g && ls content/pickers/*Page.qml) content/CorePage.qml content/ListPage.qml
           content/NavigationPage.qml content/ButtonsControlsPage.qml content/PickerPage.qml
           content/TextInputPage.qml)
fi
mkdir -p shots/sweep
scripts/deploy.sh
for p in "${pages[@]}"; do
    n=$(basename "$p" .qml)
    ENV=${ENV:-} scripts/run.sh --app 9 --page "$p" > "shots/sweep/$n.log" 2>&1
    scripts/shot.sh "sweep/$n" > /dev/null
    echo "$n: $(grep -c . "shots/sweep/$n.log") log lines"
done
scripts/run.sh --stop
