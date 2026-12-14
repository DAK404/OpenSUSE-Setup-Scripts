#!/bin/bash

set -euo pipefail

# >>> Codecs (Packman Essentials Repository) Installation <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Codecs/Codecs-packman-essentials.sh)"

REPO_INIT_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-RepoInit.sh'

REPO_NAME='Packman Essentials'
REPO_ALIAS='packman-essentials'
REPO_URL='https://ftp.gwdg.de/pub/linux/misc/packman/suse/openSUSE_Tumbleweed/Essentials/'
REPO_GPG=''

TARGET_PKG=('ffmpeg' 'gstreamer-plugins-'{good,bad,ugly,libav} 'libavcodec*' 'vlc-codecs')

bash -c "$(curl -fsSL "$REPO_INIT_URL")" -- "$REPO_NAME" "$REPO_ALIAS" "$REPO_URL" "$REPO_GPG"
zypper --non-interactive modifyrepo -p 90 "$REPO_ALIAS"
zypper --non-interactive dup -y --from "$REPO_ALIAS" --allow-vendor-change
zypper --non-interactive install -y --from "$REPO_ALIAS" --allow-vendor-change "${TARGET_PKG[@]}"
