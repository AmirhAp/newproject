#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "$0")/utils.sh"

PROJECT_PATH="${1:-}"

if [ -z "$PROJECT_PATH" ]; then
  echo "Usage: cursor.sh <project-path>"
  exit 1
fi

CURSOR_DIR="$PROJECT_PATH/.cursor"

log "Setting up Cursor config" "CURSOR"

ensure_dir "$CURSOR_DIR"
ensure_dir "$CURSOR_DIR/rules"
ensure_dir "$CURSOR_DIR/plans"
ensure_dir "$CURSOR_DIR/skills"


log "Cursor setup complete" "CURSOR"


echo "---------------"