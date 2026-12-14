#!/bin/bash

set -euo pipefail

# >>> Cockpit and Myrlyn Installation <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Package-Installation/Pkg-Cockpit.sh)"

# Install Cockpit and Myrlyn packages
INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'
TARGET_PKG=('patterns-cockpit' 'myrlyn')

bash -c "$(curl -fsSL "$INSTALLER_URL")" -- "${TARGET_PKG[@]}"

# Enable cockpit
systemctl enable --now cockpit.socket

# Add Cockpit to the firewall to be able to access the tool from other devices
if systemctl is-active --quiet firewalld; then
    firewall-cmd --permanent --zone=public --add-service=cockpit
    firewall-cmd --reload
fi

echo "Now, go to https://localhost:9090 to access Cockpit."
