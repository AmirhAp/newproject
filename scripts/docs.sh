#!/usr/bin/env bash
set -euo pipefail

# load shared functions
source "$(dirname "$0")/utils.sh"

PROJECT_PATH="${1:-}"

if [ -z "$PROJECT_PATH" ]; then
  echo "Usage: docs.sh <project-path>"
  exit 1
fi

DOCS_DIR="$PROJECT_PATH/docs"

log "Setting up documents at $DOCS_DIR" "DOCS"

ensure_dir "$DOCS_DIR"
cd "$DOCS_DIR"

ensure_file "project-brief.md"
ensure_file "architecture.md"


echo "---------------"