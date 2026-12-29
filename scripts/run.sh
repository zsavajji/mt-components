#!/usr/bin/env bash
# Run a QML page (with qt5's dev-tree qmlscene) or the showcase app on the phone, in the grid's
# environment (qt5's run-page.sh) plus this tree's imports. Deploys first, waits SECS, prints the
# log (mtc/run.log there). Kills what it started last time (PID in mtc/run.pid).
#   scripts/run.sh tests/hello.qml [secs=6] [args...]   a page, path relative to this tree
#   scripts/run.sh --app [secs] [--page content/core/Dialogs.qml]   the showcase (showcase/showcase)
#   scripts/run.sh --stop
# ENV adds variables, e.g. ENV=QT_LOGGING_RULES=qt.qml.connections=false.
set -euo pipefail
cd "$(dirname "$0")/.."
PHONE=${PHONE:-n9}
what=${1:?page, --app or --stop}
secs=${2:-6}
shift $(( $# < 2 ? $# : 2 ))
[ "$what" = --stop ] || scripts/deploy.sh
ssh -l user "$PHONE" sh -s -- "$what" "$secs" "'${ENV:-}'" "$@" 2>/dev/null <<'SH'
M=/home/user/mtc
[ -f $M/run.pid ] && kill $(cat $M/run.pid) 2>/dev/null && sleep 1
rm -f $M/run.pid
[ "$1" = --stop ] && exit
what=$1 secs=$2 env=$3
shift 3
. /tmp/session_bus_address.user
R="dbus-send --system --type=method_call --dest=com.nokia.mce /com/nokia/mce/request com.nokia.mce.request"
$R.req_display_state_on
# req_tklock_mode_change needs mce::TKLockControl; systemui's callback (1 = unlock) is open to all.
$R.tklock_callback int32:1
cd $M
if [ "$what" = --app ]; then set -- $M/showcase/showcase "$@"
else set -- /home/user/qt5/bin/qmlscene --fullscreen "$what" "$@"; fi
env -i DBUS_SESSION_BUS_ADDRESS=$DBUS_SESSION_BUS_ADDRESS DISPLAY=:0 HOME=/home/user LANG=en_GB \
    PATH=/usr/bin:/bin QT_IM_MODULE=MInputContext TMPDIR=/var/tmp USER=user \
    XDG_CACHE_HOME=/home/user/.cache XDG_DATA_HOME=/home/user/.local/share/ \
    QML2_IMPORT_PATH=$M/imports $env "$@" > $M/run.log 2>&1 &
echo $! > $M/run.pid
sleep $secs
grep -v -e EGLConfig -e QEGLPlatformContext -e XDG_RUNTIME_DIR \
    -e 'does not contain a module identifier directive' -e LocalThemeDaemonClient $M/run.log; true
SH
