# Repository Guidelines

## Project Structure & Module Organization

This project ports Meltemi Qt Quick components to Qt 5.15 on the Nokia N9. Reusable QML modules and their assets live under `imports/`, including `QtQuickComponents/Mt`, `Savvy`, `SPhone`, and `com/nokia`. Keep module exports in their respective `qmldir` files. The C++ launcher and showcase pages are in `showcase/`; gallery images and translations are alongside its QML. Device smoke checks are in `tests/`, helper scripts in `scripts/`, screenshots in `shots/`, and generated packages in `deb/` and `build/`. `PLAN.md` describes the port and device setup.

## Build, Test, and Development Commands

The workflow requires the Qt 5 Harmattan development tree and an N9 accessible over SSH as `user@n9`; set `QT5` or `PHONE` to override the defaults.

- `scripts/package.sh` cross-builds the launcher and creates an armel Debian package. Set `VERSION` to choose its version. It replaces `build/package/`.
- `scripts/deploy.sh` copies changed imports, tests, and showcase files to `/home/user/mtc`; `FULL=1` copies all files.
- `scripts/run.sh --app 6` deploys and runs the showcase; `scripts/run.sh --stop` stops the process started by the script.
- `scripts/shot.sh NAME` saves a phone screenshot under `shots/`; it requires Python Pillow and the phone screenshot tool.

## Coding Style & Naming Conventions

Follow the surrounding QML and C++ style: four-space indentation, descriptive camelCase properties and functions, and PascalCase QML component filenames. Preserve Qt Quick 2.0 compatibility and existing module versions. Match local formatting in imported code and keep assets near the components that use them. No repository-wide formatter or linter is configured.

## Testing Guidelines

Tests are QML smoke pages, not an automated unit-test suite. Run `scripts/run.sh tests/hello.qml 6` for a basic device check. Run `ENV=QML_XHR_ALLOW_FILE_READ=1 scripts/run.sh tests/load-all.qml 60` to instantiate exported types; inspect the log for `FAIL` and the final `DONE` summary. Use `scripts/sweep.sh` for gallery screenshots and logs, and manually exercise affected controls on the phone. Add focused QML checks under `tests/` when needed. No coverage threshold is specified.

## Changes & Reviews

Keep changes focused and describe the affected component and behavior in commits and pull requests. Include device test commands, results, related issues, and screenshots for visible changes. Git history is unavailable in this checkout, so no established commit format can be verified.

## Device Safety

Keep project files on the phone under `/home/user/mtc`. Leave root operations and package installation to the device owner; see `PLAN.md` for the phone workflow.
