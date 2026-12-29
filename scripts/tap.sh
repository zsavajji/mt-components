#!/usr/bin/env bash
# Fake a finger on the phone (qt5's xtouch) at portrait screen pixels, as in shots/*.png (480x854).
#   scripts/tap.sh X Y             tap
#   scripts/tap.sh X Y X2 Y2 [ms]  drag from X,Y to X2,Y2 in 10 steps over ms (default 300)
set -euo pipefail
PHONE=${PHONE:-n9}
# xtouch takes landscape pixels (854x480): portrait (x, y) is landscape (y, 479 - x).
if [ $# -ge 4 ]; then
    ms=${5:-300}
    cmd="p $2 $((479 - $1))"
    for i in 1 2 3 4 5 6 7 8 9 10; do
        cmd="$cmd w $((ms / 10)) m $(( $2 + ($4 - $2) * i / 10 )) $(( 479 - ($1 + ($3 - $1) * i / 10) ))"
    done
    cmd="$cmd r"
else
    cmd="p $2 $((479 - $1)) w 80 r"
fi
# Keeps the display from blanking for another minute first (MCE's blanking pause, open to all).
ssh -l user "$PHONE" "dbus-send --system --type=method_call --dest=com.nokia.mce /com/nokia/mce/request \
    com.nokia.mce.request.req_display_blanking_pause; DISPLAY=:0 /home/user/xtouch $cmd" 2>/dev/null
