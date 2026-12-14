#!/bin/bash

set -euo pipefail

# >>> Brave Browser Installation <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Browsers/Browser-Brave.sh)"

REPO_INIT_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-RepoInit.sh'
INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'

REPO_NAME='Brave Browser'
REPO_ALIAS='brave-browser'
REPO_URL='https://brave-browser-rpm-release.s3.brave.com/x86_64/'
REPO_GPG='https://brave-browser-rpm-release.s3.brave.com/brave-core.asc'

TARGET_PKG='brave-browser'

bash -c "$(curl -fsSL "$REPO_INIT_URL")" -- "$REPO_NAME" "$REPO_ALIAS" "$REPO_URL" "$REPO_GPG"
bash -c "$(curl -fsSL "$INSTALLER_URL")" -- "$TARGET_PKG"
