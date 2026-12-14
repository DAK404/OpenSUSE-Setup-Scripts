#!/bin/bash

set -euo pipefail

# >>> Package Installation Utility <<<
#
# This is a utility that is not intended to be run directly.
# Please provide at least one package name to install.

# Validate arguments
if [[ $# -lt 1 ]]; then
    echo "Usage:" >&2
    echo "<PACKAGE_NAME> [ADDITIONAL_PACKAGE_1 ...]" >&2
    exit 1
fi

# Install all specified packages
zypper --non-interactive install -y "$@"
