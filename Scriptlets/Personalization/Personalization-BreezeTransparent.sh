#!/bin/bash

set -euo pipefail

# >>> Personalization: Breeze Transparent Plasma Style <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Personalization/Personalization-BreezeTransparent.sh)"

INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'
bash -c "$(curl -fsSL "$INSTALLER_URL")" -- git

echo "[ INFORMATION ] Installing: Breeze Transparent Plasma Style"

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

# Download the Breeze Transparent Plasma Style (Thanks Gumbachi!)
git clone --depth 1 https://github.com/Gumbachi/Breeze-Transparent.git "$TMP_DIR/Breeze-Transparent"

# Clean up repository metadata and preview assets before installing
rm -rf "$TMP_DIR/Breeze-Transparent/.git" \
       "$TMP_DIR/Breeze-Transparent/assets" \
       "$TMP_DIR/Breeze-Transparent/README.md"

# Install the Plasma Style system-wide
mkdir -p /usr/share/plasma/desktoptheme
rm -rf /usr/share/plasma/desktoptheme/Breeze-Transparent
cp -r "$TMP_DIR/Breeze-Transparent" /usr/share/plasma/desktoptheme/

echo "[ INFORMATION ] Breeze Transparent Plasma Style Installed"
