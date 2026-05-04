#!/usr/bin/env bash
set -euo pipefail

# load shared functions
source "$(dirname "$0")/utils.sh"

PROJECT_PATH="${1:-}"

if [ -z "$PROJECT_PATH" ]; then
  echo "Usage: backend.sh <project-path>"
  exit 1
fi

BACKEND_DIR="$PROJECT_PATH/backend"

log "Setting up backend at $BACKEND_DIR" "BACKEND"

ensure_dir "$BACKEND_DIR"
cd "$BACKEND_DIR"

if [ ! -f "pyproject.toml" ]; then
  run poetry init --no-interaction --name "backend" 
  run poetry add fastapi uvicorn pydantic
  run poetry add --group test httpx pytest ruff
else
  log "Backend already initialized" "BACKEND"
fi

ensure_dir "app"
ensure_dir "test"

ensure_dir "app/api"
ensure_dir "app/schemas"
ensure_dir "app/models"
ensure_dir "app/services"
ensure_dir "app/repositories"
ensure_dir "app/core"


if [ ! -f "app/main.py" ]; then
  cat > app/main.py <<EOF
from fastapi import FastAPI

app = FastAPI()

@app.get("/health")
def health():
    return {"status": "ok"}
EOF
fi

log "app/main.py has been initialized" "BACKEND"
log "Backend setup complete" "BACKEND"

echo "---------------"
