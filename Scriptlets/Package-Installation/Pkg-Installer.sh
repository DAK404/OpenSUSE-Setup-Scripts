#!/bin/bash

set -euo pipefail

# >>> Repository and Package Installation Utility <<<
#
# This is a utility that is not intended to be run directly.
# Please provide valid arguments to help facilitate in installing a package effectively.

# Validate arguments
if [[ $# -lt 4 ]]; then
    echo "Usage:" >&2
    echo "<REPO_NAME> <REPO_ALIAS> <REPO_URL> <PACKAGE_NAME> [ADDITIONAL_PACKAGE_1 ...]" >&2
    exit 1
fi

REPO_NAME="$1"
REPO_ALIAS="$2"
REPO_URL="$3"
PACKAGES=("${@:4}")

# Add repo only if the alias does not already exist
if ! zypper repos "$REPO_ALIAS" &>/dev/null; then
    zypper --non-interactive addrepo --refresh --gpgcheck --name "$REPO_NAME" "$REPO_URL" "$REPO_ALIAS"
fi

# Refresh only the target repo and auto-import its GPG key
zypper --non-interactive --gpg-auto-import-keys refresh "$REPO_ALIAS"

# Install all specified packages
zypper --non-interactive install -y "${PACKAGES[@]}"
