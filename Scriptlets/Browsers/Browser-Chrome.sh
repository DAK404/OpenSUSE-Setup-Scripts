#!/bin/bash

set -euo pipefail

# >>> Google Chrome Browser Installation <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Browsers/Browser-Chrome.sh)"

REPO_INIT_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-RepoInit.sh'
INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'

REPO_NAME='Google Chrome'
REPO_ALIAS='google-chrome'
REPO_URL='https://dl.google.com/linux/chrome/rpm/stable/x86_64'
REPO_GPG='https://dl.google.com/linux/linux_signing_key.pub'

TARGET_PKG='google-chrome-stable'

bash -c "$(curl -fsSL "$REPO_INIT_URL")" -- "$REPO_NAME" "$REPO_ALIAS" "$REPO_URL" "$REPO_GPG"
bash -c "$(curl -fsSL "$INSTALLER_URL")" -- "$TARGET_PKG"
