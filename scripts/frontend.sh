#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "$0")/utils.sh"

PROJECT_PATH="${1:-}"

if [ -z "$PROJECT_PATH" ]; then
  echo "Usage: frontend.sh <project-path>"
  exit 1
fi

FRONTEND_DIR="$PROJECT_PATH/frontend"

log "Setting up frontend at $FRONTEND_DIR" "FRONTEND"

ensure_dir "$PROJECT_PATH"

cd "$PROJECT_PATH"

if [ ! -d "$FRONTEND_DIR" ]; then
  run npm create vite@latest frontend -- --template react-ts --no-interactive
  cd frontend
  run npm install
else
  log "Frontend already exists" "FRONTEND"
fi

log "Frontend setup complete" "FRONTEND"

echo "---------------"