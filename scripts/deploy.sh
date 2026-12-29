#!/usr/bin/env bash
# Copy imports/, tests/ and the showcase (QML, binary) to /home/user/mtc on the phone.
# Only files changed since the last deploy (stamp: .deployed); FULL=1 sends everything.
# Files deleted here stay on the phone.
set -euo pipefail
cd "$(dirname "$0")/.."
PHONE=${PHONE:-n9}
newer=()
[ -f .deployed ] && [ -z "${FULL:-}" ] && newer=(-newer .deployed)
touch .deploy-next
find imports tests showcase/qml $(ls showcase/showcase 2>/dev/null) -type f "${newer[@]}" -print0 |
    tar -c --null -T - | ssh -l user "$PHONE" 'mkdir -p /home/user/mtc && tar -C /home/user/mtc -x' 2>/dev/null
mv .deploy-next .deployed
