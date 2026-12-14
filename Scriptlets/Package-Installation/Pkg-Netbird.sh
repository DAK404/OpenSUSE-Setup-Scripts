#!/bin/bash

# >>> Netbird Installation <<<
#
# This Script Can Be Run With A Single Line Command:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Package-Installation/Pkg-Netbird.sh)"

zypper --non-interactive addrepo -f -g https://pkgs.netbird.io/yum/ netbird
zypper --gpg-auto-import-keys refresh netbird
zypper install netbird
