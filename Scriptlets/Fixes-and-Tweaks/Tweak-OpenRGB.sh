#!/bin/bash

set -euo pipefail

# >>> OpenRGB Installation & Configuration <<<
#
# This scriptlet can run directly from the shell using the following command in an elevated shell:
# bash -c "$(curl -fsSL https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Scriptlets/Fixes-and-Tweaks/Tweak-OpenRGB.sh)"

# --- Install OpenRGB Tools --- #

INSTALLER_URL='https://raw.githubusercontent.com/DAK404/OpenSUSE-Setup-Scripts/main/Utilities/Util-Pkg-Installer.sh'
TARGET_PKG=('OpenRGB' 'i2c-tools')
bash -c "$(curl -fsSL "$INSTALLER_URL")" -- "${TARGET_PKG[@]}"

# Just following the steps outlined in OpenRGB Source Code
# https://gitlab.com/CalcProgrammer1/OpenRGB/-/tree/master/Documentation?ref_type=heads

# --- Load the i2c-dev kernel module --- #
echo "[ INFORMATION ] Loading i2c-dev Kernel Module"
modprobe i2c-dev

# --- Create config file to load the i2c module at boot --- #
echo "[ INFORMATION ] Configuring i2c-dev modules to load up at boot"
touch /etc/modules-load.d/i2c.conf && sh -c 'echo "i2c-dev" >> /etc/modules-load.d/i2c.conf'

# --- AMD CHIPSETS --- #
# WARNING! This will configure the system to load the i2c driver for AMD configurations only!
echo "[  ATTENTION  ] Loading i2c-piix4 for SMBus Access (AMD SPECIFIC)"
modprobe i2c-piix4

# --!ATTENTION!-- #
# In case RAM RGB or other LED controllers are not loading the profile on startup, you need to add the entries manually.
# This is out of scope due to the numerous configurations and boards that are out there.

# --- INTEL CHIPSETS --- #

# UNTESTED! Here is the configuration required for Intel motherboards/chipsets. Use at your own risk.
# echo "[  ATTENTION  ] Loading i2c-i801 & i2c-nct6775 for SMBus Access (INTEL SPECIFIC)"
# modprobe i2c-i801
# modprobe i2c-nct6775
