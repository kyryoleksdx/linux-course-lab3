#!/bin/bash

TARGET_DIR=${1:-.}

if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: '$TARGET_DIR' is not a directory."
    exit 1
fi

echo "Target directory: $TARGET_DIR"

echo "Step 1: removing empty files..."
find "$TARGET_DIR" -type f -empty -print -delete

echo "Step 2: removing empty directories..."
# -depth щоб спочатку обробляти вміст, а потім саму директорію
find "$TARGET_DIR" -depth -type d -empty -print -delete

echo "Cleanup finished."
