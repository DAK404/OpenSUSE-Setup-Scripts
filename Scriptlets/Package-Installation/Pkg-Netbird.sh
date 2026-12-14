#!/bin/bash

set -euo pipefail

# >>> Netbird Installation <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Package-Installation/Pkg-Netbird.sh)"

REPO_INIT_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-RepoInit.sh'
INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'

REPO_NAME='Netbird'
REPO_ALIAS='netbird'
REPO_URL='https://pkgs.netbird.io/yum/'

# No requirement for importing GPG key explicitly
REPO_GPG=''

TARGET_PKG='netbird'

bash -c "$(curl -fsSL "$REPO_INIT_URL")" -- "$REPO_NAME" "$REPO_ALIAS" "$REPO_URL" "$REPO_GPG"
bash -c "$(curl -fsSL "$INSTALLER_URL")" -- "$TARGET_PKG"
