#!/bin/bash

set -euo pipefail

# >>> Codecs (Main Repository) Installation <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Codecs/Codecs-main.sh)"

INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'
TARGET_PKG=('ffmpeg' 'gstreamer-plugins-'{good,bad,ugly,libav} 'libavcodec' 'vlc-codecs')

bash -c "$(curl -fsSL "$INSTALLER_URL")" -- "${TARGET_PKG[@]}"
