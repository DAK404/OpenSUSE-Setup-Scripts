#!/bin/bash

set -euo pipefail

# >>> Gaming Packages Installation <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Package-Installation/Pkg-Gaming.sh)"

INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'
TARGET_PKG=('dxvk' 'wine' 'lutris' 'steam' 'gamemode' 'gamescope')

bash -c "$(curl -fsSL "$INSTALLER_URL")" -- "${TARGET_PKG[@]}"

flatpak remote-add --if-not-exists flathub https://flathub.org

flatpak install -y flathub \
    dev.vencord.Vesktop \
    com.obsproject.Studio \
    org.freedesktop.Platform.GStreamer.gstreamer-vaapi \
    com.obsproject.Studio.Plugin.VkCapture
