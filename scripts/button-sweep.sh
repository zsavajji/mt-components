#!/usr/bin/env bash
# Taps every button of each page, each time in a fresh app, and reports what changed: pixels
# (status bar left out) and new log lines. "0 px, no log" means the button did nothing visible.
#   scripts/button-sweep.sh content/core/Dialogs.qml ../pages/SavvyPage.qml ...
set -uo pipefail
cd "$(dirname "$0")/.."
PHONE=${PHONE:-n9}
mkdir -p shots/buttons
scripts/deploy.sh
for page in "$@"; do
    n=$(basename "$page" .qml)
    mapfile -t list < <(scripts/run.sh --app 6 --page "$page" --buttons | grep 'BUTTON' | sed 's/^qml: BUTTON //')
    scripts/shot.sh "buttons/$n-0" > /dev/null
    i=0
    for b in "${list[@]}"; do
        read -r x y text <<< "$b"
        i=$((i + 1))
        scripts/run.sh --app 6 --page "$page" > /dev/null
        before=$(ssh -l user "$PHONE" 'wc -l < /home/user/mtc/run.log' 2>/dev/null)
        ssh -l user "$PHONE" "dbus-send --system --type=method_call --dest=com.nokia.mce /com/nokia/mce/request \
            com.nokia.mce.request.req_display_blanking_pause; DISPLAY=:0 /home/user/xtouch p $x $y w 80 r" 2>/dev/null
        sleep 1.5
        scripts/shot.sh "buttons/$n-$i" > /dev/null
        log=$(ssh -l user "$PHONE" "tail -n +$((before + 1)) /home/user/mtc/run.log" 2>/dev/null | grep -v -e EGLConfig -e QEGLPlatform | head -3 | cut -c1-150 | tr '\n' ' ')
        px=$(python3 - "shots/buttons/$n-0.png" "shots/buttons/$n-$i.png" <<'PY'
import sys
from PIL import Image, ImageChops
a, b = (Image.open(f).convert("L").crop((0, 40, 480, 854)) for f in sys.argv[1:])
print(sum(1 for v in ImageChops.difference(a, b).point(lambda v: 255 if v > 24 else 0).tobytes() if v))
PY
)
        echo "$n | $text | $px px | $log"
    done
done
scripts/run.sh --stop
