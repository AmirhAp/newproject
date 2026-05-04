#!/usr/bin/env bash
set -euo pipefail

APP_NAME="newproject"
INSTALL_DIR="$HOME/.local/bin"

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_FILE="$REPO_DIR/bin/$APP_NAME"
TARGET_FILE="$INSTALL_DIR/$APP_NAME"

if [ ! -f "$SOURCE_FILE" ]; then
  echo "Error: could not find $SOURCE_FILE"
  exit 1
fi

mkdir -p "$INSTALL_DIR"

chmod +x "$SOURCE_FILE"
chmod +x "$REPO_DIR/scripts/"*.sh || true

ln -sf "$SOURCE_FILE" "$TARGET_FILE"

echo "Installed $APP_NAME"
echo "Command: $TARGET_FILE"
echo ""

case ":$PATH:" in
  *":$INSTALL_DIR:"*)
    echo "$INSTALL_DIR is already in your PATH."
    ;;
  *)
    echo "$INSTALL_DIR is not in your PATH."
    echo ""
    echo "Add this to your shell config:"
    echo "export PATH=\"\$HOME/.local/bin:\$PATH\""
    echo ""
    echo "For zsh, run:"
    echo "echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.zshrc"
    echo "source ~/.zshrc"
    ;;
esac

echo ""
echo "Test it with:"
echo "newproject --version"