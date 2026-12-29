# Meltemi Components on the Nokia N9

**Meltemi Components** is a Qt Quick showcase for the Nokia N9 running MeeGo Harmattan. It brings the Meltemi widget gallery and selected Savvy, SPhone, video, and widget demos to the N9 through the Qt 5.15 Harmattan port. The gallery includes buttons, lists, navigation, pickers, dialogs, and text input. The widget demos use sample data.

Version 0.7 supports portrait and landscape layouts, page orientation locks, and Meltemi’s fade and bounce transition when the layout rotates. It keeps the Back toolbar at the bottom after rotation. Launching the showcase again brings the existing window forward when the session D-Bus is available.

## Install on the N9

Use an N9 running Harmattan PR1.3 with Developer mode enabled. Get the following
`armel` packages from the [Qt 5 Harmattan releases](https://github.com/zsavajji/qt5-harmattan/releases).
Use **5.15.19-9 or later** for all three:

| Package | Provides |
| --- | --- |
| `qt5-harmattan` | Qt 5.15 runtime under `/opt/qt5` |
| `qt5-meego-components` | The `com.nokia.meego` QML module and status bar |
| `qt5-meego-inputcontext` | Integration with the Harmattan keyboard |

Copy the three runtime packages and `mt-showcase_0.7_armel.deb` to
`/home/user/MyDocs/` on the phone. For runtime version 5.15.19-9, run these
commands in the phone terminal or over SSH:

```sh
devel-su
cd /home/user/MyDocs
dpkg -i qt5-harmattan_5.15.19-9_armel.deb \
  qt5-meego-components_5.15.19-9_armel.deb \
  qt5-meego-inputcontext_5.15.19-9_armel.deb
dpkg -i mt-showcase_0.7_armel.deb
exit
```

If you downloaded a newer runtime release, substitute its filenames. Check the
installation with `dpkg -l 'qt5-*' mt-showcase` and open **Meltemi Components**
from the app grid. When upgrading, the package closes the running installed
showcase so you can reopen the updated version. To remove it, run
`dpkg -r mt-showcase` from a `devel-su` shell.

## Build from source

Use the [Qt 5 Harmattan SDK guide](https://github.com/zsavajji/qt5-harmattan/blob/HEAD/docs/developing.md)
for the full SDK setup. The prebuilt SDK requires a Linux x86-64 host with glibc
2.43 or later. Install Bash, make, rsync, Perl, xz, GNU binutils (`ar`), and
`dpkg-deb` 1.19 or later. Install Nokia Qt SDK 1.2.1 with the Harmattan target
(MADDE), normally under `~/QtSDK`. Set `QT_SDK_PATH` for another location or
`MADDE_SYSROOT` if you keep the MADDE sysroot separately. The packager uses
MADDE's `gendigsigsums` tool.

Extract the SDK archive from the Qt 5 Harmattan releases and set up its
sysroot. The SDK supplies the GCC 14 ARM cross compiler, `qmake`, and
`qmlcachegen`. From this repository, with the archive extracted beside it:

```sh
../qt5-harmattan-sdk-5.15.19-9-linux-x86_64/scripts/setup-sysroot.sh
QT5="$(realpath ../qt5-harmattan-sdk-5.15.19-9-linux-x86_64)" VERSION=0.7 scripts/package.sh
```

You can also point `QT5` at a built checkout of
[qt5-harmattan](https://github.com/zsavajji/qt5-harmattan). The packager loads
that tree's `scripts/env.sh`, cross-compiles the launcher, precompiles QML,
and writes `deb/mt-showcase_0.7_armel.deb`. The launcher and gallery live in
`showcase/`, and reusable QML modules and their assets live in `imports/`.

The imported components came from Meltemi prototype build
`0.0.01.11w49a` (5 December 2011).

## Test on a device

For these tests, stage the Qt 5 development runtime at `/home/user/qt5` on the N9. With SSH configured as `user@n9`, run these commands from the host after building the showcase. Set `PHONE` if you use a different SSH host alias.

```sh
scripts/run.sh --app 6
ENV=QML_XHR_ALLOW_FILE_READ=1 scripts/run.sh tests/load-all.qml 60
scripts/run.sh --stop
```

The first command launches the development build. The second instantiates the exported QML types and prints a `DONE` summary. Close the installed showcase before launching the development build so that the launch opens the test copy. For a manual rotation check, open a gallery subpage, rotate the phone in both directions, and tap Back in landscape.

## Source and redistribution

The tree includes original Nokia Meltemi QML and artwork, and all copyright for those is Nokia's.
