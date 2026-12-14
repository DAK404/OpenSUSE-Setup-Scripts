#!/bin/bash

set -euo pipefail

# >>> Personalization: Posy's Cursor Set <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Personalization/Personalization-PosysCursors.sh)"

INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'
bash -c "$(curl -fsSL "$INSTALLER_URL")" -- git

echo "[ INFORMATION ] Installing: Posy's Cursor Set"

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

# Download Posy's Cursor Set (Thanks Michiel "Posy" de Boer and Simtrani for porting this to Linux!)
git clone --depth 1 https://github.com/simtrami/posy-improved-cursor-linux.git "$TMP_DIR/posy-cursors"

# Install only the cursor theme directories to /usr/share/icons
cp -r "$TMP_DIR/posy-cursors"/Posy_Cursor* /usr/share/icons/

echo "[ INFORMATION ] Posy's Cursor Set Installed"
