#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-.}"

if [ ! -d "$TARGET_DIR" ]; then
  echo "Error: '$TARGET_DIR' is not a valid directory."
  exit 1
fi

echo "Files in '$TARGET_DIR':"
find "$TARGET_DIR" -maxdepth 2 -not -path '*/.*' | sort
