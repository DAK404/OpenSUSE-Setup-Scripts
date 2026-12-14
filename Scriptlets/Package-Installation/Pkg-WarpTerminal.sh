#!/bin/bash

set -euo pipefail

# >>> Warp Terminal Installation <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Package-Installation/Pkg-WarpTerminal.sh)"

REPO_INIT_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-RepoInit.sh'
INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'

REPO_NAME='Warp Terminal'
REPO_ALIAS='warpdotdev'
REPO_URL='https://releases.warp.dev/linux/rpm/stable'
REPO_GPG='https://releases.warp.dev/linux/keys/warp.asc'

TARGET_PKG='warp-terminal'

bash -c "$(curl -fsSL "$REPO_INIT_URL")" -- "$REPO_NAME" "$REPO_ALIAS" "$REPO_URL" "$REPO_GPG"
bash -c "$(curl -fsSL "$INSTALLER_URL")" -- "$TARGET_PKG"
