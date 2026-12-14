#!/bin/bash

set -euo pipefail

# >>> System Utilities Installation <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Package-Installation/Pkg-SysUtilities.sh)"

INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'
TARGET_PKG=('kdeconnect-kde' 'filelight' 'bleachbit' 'libdbusmenu-glib4' 'p11-kit-server' 'gnome-disk-utility' 'gnome-keyring' 'gnome-keyring-pam')

bash -c "$(curl -fsSL "$INSTALLER_URL")" -- "${TARGET_PKG[@]}"
