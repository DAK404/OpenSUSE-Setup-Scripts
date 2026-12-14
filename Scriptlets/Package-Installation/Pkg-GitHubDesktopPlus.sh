#!/bin/bash

# >>> GitHub Desktop Plus Installation <<<
#
# This Script Can Be Run With A Single Line Command:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Package-Installation/Pkg-GitHubDesktopPlus.sh)"

REPO_URL='https://rpm.desktop-plus.org/'
REPO_ALIAS='GitHub-Desktop-Plus'

zypper --non-interactive addrepo --refresh --gpgcheck --name "Desktop Plus" "$REPO_URL" "$REPO_ALIAS"
zypper --non-interactive --gpg-auto-import-keys refresh "$REPO_ALIAS"
zypper --non-interactive install -y desktop-plus
