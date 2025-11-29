#!/bin/bash

TARGET_DIR=${1:-.}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLEANUP_SCRIPT="$SCRIPT_DIR/clean.sh"

if [ ! -x "$CLEANUP_SCRIPT" ]; then
    echo "Error: cleanup script '$CLEANUP_SCRIPT' is not executable."
    echo "Run: chmod +x \"$CLEANUP_SCRIPT\""
    exit 1
fi

gnome-terminal -- bash -c "\"$CLEANUP_SCRIPT\" \"$TARGET_DIR\"; \
echo; echo 'Cleanup finished. Press Enter to close this window...'; read -r"
