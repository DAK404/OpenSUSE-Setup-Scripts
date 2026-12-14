#!/bin/bash

set -euo pipefail

# >>> GitHub Desktop Plus Installation <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Package-Installation/Pkg-GitHubDesktopPlus.sh)"

REPO_INIT_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-RepoInit.sh'
INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'

REPO_NAME='GitHub Desktop Plus'
REPO_ALIAS='github-desktop-plus'
REPO_URL='https://rpm.desktop-plus.org/'
REPO_GPG='https://gpg.desktop-plus.org/public.key'

TARGET_PKG=('desktop-plus' 'git')

bash -c "$(curl -fsSL "$REPO_INIT_URL")" -- "$REPO_NAME" "$REPO_ALIAS" "$REPO_URL" "$REPO_GPG"
bash -c "$(curl -fsSL "$INSTALLER_URL")" -- "${TARGET_PKG[@]}"
