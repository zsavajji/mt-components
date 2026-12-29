#!/usr/bin/env bash
# Phase 8: build deb/mt-showcase_<VERSION>_armel.deb. /opt/mt-showcase mirrors this tree
# (showcase/ with the binary and qml/, imports/), with precompiled QML next to the sources,
# a grid entry, and Aegis GRP::video for the Video page. The user installs it (devel-su, dpkg -i).
set -euo pipefail
cd "$(dirname "$0")/.."
HERE=$PWD
. "${QT5:-$HOME/projects/qt5-harmattan}/scripts/env.sh"
APP=mt-showcase
VERSION=${VERSION:-0.1}
B=$HERE/build/package
S=$B/$APP
O=$S/opt/$APP
rm -rf "$B" && mkdir -p "$S/DEBIAN" "$O/showcase" "$HERE/deb"

(cd showcase && mkdir -p build && cd build && "$WORK/host/bin/qmake" ../showcase.pro >/dev/null && make -s -j8 >/dev/null)
install -m 755 showcase/showcase "$O/showcase/showcase"
"$TOOLCHAIN_PREFIX-strip" "$O/showcase/showcase"
# Not packaged: Savvy's keyboard (the N9 has one), Nokia's build and test files, a test video.
rsync -a --exclude='*.pro' --exclude='*.qmlproject*' --exclude=tests --exclude=Keyboard \
    --exclude=test.avi imports "$O/"
rsync -a --exclude='*.pro' --exclude='*.qmlproject*' --exclude=tests --exclude=test.avi \
    showcase/qml "$O/showcase/"

# Cache files (file.qmlc, file.jsc) next to the sources, as qt5 does for com.nokia.meego:
# otherwise the first start compiles every file and writes the results to flash. A .qmlc holds
# its source's mtime in ms and a .deb keeps whole seconds: round the mtimes down first.
find "$O" \( -name '*.qml' -o -name '*.js' \) -print0 | while IFS= read -r -d '' f; do
    touch -d "@$(stat -c %Y "$f")" "$f"
    "$WORK/host/bin/qmlcachegen" "$f" -o "${f}c" 2>/dev/null || echo "not precompiled: ${f#$O/}"
done

install -m 755 showcase/$APP.preinst "$S/DEBIAN/preinst"
install -D -m 644 showcase/$APP.desktop "$S/usr/share/applications/$APP.desktop"
install -D -m 644 showcase/${APP}80.png "$S/usr/share/icons/hicolor/80x80/apps/${APP}80.png"
cat > "$S/DEBIAN/control" <<CONTROL
Package: $APP
Version: $VERSION
Architecture: armel
Maintainer: ${MAINTAINER:-Andrea Faggin <blackbird5308@gmail.com>}
Installed-Size: $(du -sk --exclude=DEBIAN "$S" | cut -f1)
Section: user/other
Priority: optional
Depends: qt5-harmattan (>= 5.15.19-9), qt5-meego-components (>= 5.15.19-9), qt5-meego-inputcontext (>= 5.15.19-9)
Description: Meltemi's Qt Quick components on Qt 5
 Nokia's component gallery for Meltemi (QtQuickComponents.Mt), and the Savvy, SPhone, video
 and widget components from the same prototype, ported to Qt 5.15.
CONTROL
(cd "$S" && find . -type f ! -path './DEBIAN/*' -printf '%P\0' | xargs -0 md5sum > DEBIAN/md5sums)
perl "$QT_SDK_PATH/Madde/madbin/gendigsigsums" -o com.nokia.maemo "$S.digsigsums" "$S"
mv "$S.digsigsums" "$S/DEBIAN/digsigsums"
chmod -R go-w "$S"
deb=$HERE/deb/${APP}_${VERSION}_armel.deb
dpkg-deb --root-owner-group -Zgzip --build "$S" "$deb" >/dev/null
cp showcase/$APP.aegis "$B/_aegis"
(cd "$B" && ar q "$deb" _aegis)
ls -la "$deb"
