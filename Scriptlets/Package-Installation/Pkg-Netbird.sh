#!/bin/bash

# >>> Netbird Installation <<<
#
# This Script Can Be Run With A Single Line Command:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Package-Installation/Pkg-Netbird.sh)"

REPO_URL='https://pkgs.netbird.io/yum/'
REPO_ALIAS='netbird'

zypper --non-interactive addrepo --refresh --gpgcheck --name "NetBird" "$REPO_URL" "$REPO_ALIAS"
zypper --non-interactive --gpg-auto-import-keys refresh "$REPO_ALIAS"
zypper --non-interactive install -y netbird
