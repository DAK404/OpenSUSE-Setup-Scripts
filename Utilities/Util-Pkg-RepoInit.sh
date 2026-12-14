#!/bin/bash

set -euo pipefail

# >>> Repository Initialization Utility <<<
#
# This is a utility that is not intended to be run directly.
# Please provide valid arguments to initialize a Zypper repository.

# Validate arguments
if [[ $# -lt 3 ]]; then
    echo "Usage:" >&2
    echo "<REPO_NAME> <REPO_ALIAS> <REPO_URL> [GPG_KEY_URL]" >&2
    exit 1
fi

REPO_NAME="$1"
REPO_ALIAS="$2"
REPO_URL="$3"
GPG_KEY="${4:-}"

# Import explicit GPG key if provided
if [[ -n "$GPG_KEY" ]]; then
    rpm --import "$GPG_KEY"
fi

# Add repo only if the alias does not already exist
if ! zypper repos "$REPO_ALIAS" &>/dev/null; then
    zypper --non-interactive addrepo --refresh --gpgcheck --name "$REPO_NAME" "$REPO_URL" "$REPO_ALIAS"
fi

# Refresh only the target repo and auto-import its GPG key
zypper --non-interactive --gpg-auto-import-keys refresh "$REPO_ALIAS"
