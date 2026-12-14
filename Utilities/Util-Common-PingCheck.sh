#!/bin/bash

set -euo pipefail

# >>> Internet Connectivity Ping Test Utility <<<
#
# Utility to check if the internet connectivity is active.
# Returns 0 for working connection to GitHub
# Returns 1 for failed connection to GitHub

TARGET_HOST="${1:-github.com}"
STATUS=1

if ping -c 1 -W 3 "$TARGET_HOST" &>/dev/null; then
    echo "[ INFORMATION ] Ping to $TARGET_HOST Successful."
    STATUS=0
else
    echo "[ WARNING ] Ping to $TARGET_HOST Failed!" >&2
fi

echo "[ INFORMATION ] Internet Connection Check Complete"
exit "$STATUS"
