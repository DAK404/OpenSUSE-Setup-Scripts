#!/bin/bash

set -euo pipefail

# >>> Personalization: Global Theme Installation <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Personalization/Personalization-GlobalTheme.sh)"

# ---------------------------------------------------------- #

echo "[ INFORMATION ] Installing: Kvantum Manager & Theme Prerequisites"

INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'
TARGET_PKG=('git' 'kvantum-manager' 'gtk2-engine-murrine' 'sassc')

bash -c "$(curl -fsSL "$INSTALLER_URL")" -- "${TARGET_PKG[@]}"

# ---------------------------------------------------------- #

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

install_git_theme() {
    local label="$1"
    local repo_url="$2"
    local repo_dir="$TMP_DIR/$(basename "$repo_url" .git)"

    echo "[ INFORMATION ] Installing: $label"
    git clone --depth 1 "$repo_url" "$repo_dir"
    bash "$repo_dir/install.sh"
}

# Download and install MacTahoe themes via git clone (Thanks Vinceliuice!) — see notes below
install_git_theme "MacTahoe KDE & Kvantum Theme" "https://github.com/vinceliuice/MacTahoe-kde.git"
install_git_theme "MacTahoe GTK Theme"           "https://github.com/vinceliuice/MacTahoe-gtk-theme.git"
install_git_theme "MacTahoe Icon Theme"          "https://github.com/vinceliuice/MacTahoe-icon-theme.git"

# ---------------------------------------------------------- #

echo "[ INFORMATION ] Global Theme Installed"

##############################################################
# NOTES
#
# TL;DR: DO NOT USE CURL OR WGET TO DOWNLOAD THE REPO AND TO
# INSTALL THE THEMES. THAT PROCESS DOES NOT WORK RELIABLY!
#
# Please see the below discussion for the same:
# https://github.com/vinceliuice/MacTahoe-icon-theme/issues/14
#
# ------------------------------------------------------------
#
# Switched from curl to git clone because a few themes do not
# work well when downloading it as a zip file (symlinks break
# in GitHub zip archives). These issues are not found when the
# repo is cloned then installed. Using --depth 1 keeps the
# download fast and minimal while preserving symlinks.
#
##############################################################
