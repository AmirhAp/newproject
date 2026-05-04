#!/usr/bin/env bash
set -euo pipefail

APP_NAME="newproject"
INSTALL_DIR="$HOME/.local/bin"
TARGET_FILE="$INSTALL_DIR/$APP_NAME"

if [ -L "$TARGET_FILE" ]; then
  rm "$TARGET_FILE"
  echo "Removed symlink: $TARGET_FILE"
elif [ -f "$TARGET_FILE" ]; then
  echo "Warning: $TARGET_FILE exists but is not a symlink."
  echo "Not removing it automatically."
  echo "Remove manually if you are sure:"
  echo "rm \"$TARGET_FILE\""
else
  echo "$APP_NAME is not installed at $TARGET_FILE"
fi