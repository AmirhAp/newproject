#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "$0")/utils.sh"

PROJECT_PATH="${1:-}"

if [ -z "$PROJECT_PATH" ]; then
  echo "Usage: git.sh <project-path>"
  exit 1
fi

cd "$PROJECT_PATH"

log "Initializing git repository" "GIT"

if [ ! -d ".git" ]; then
  run git init
else
  log "Git already initialized" "GIT"
fi

if [ ! -f ".gitignore" ]; then
  log "Creating .gitignore" "GIT"

  cat > .gitignore <<'EOF'
# Python
__pycache__/
*.py[cod]
.venv/
.env

# Node
node_modules/
dist/
build/

# Logs
*.log

# Mac
.DS_Store

# IDE
.vscode/
.idea/
EOF

else
  log ".gitignore already exists" "GIT"
fi

run git add .
run git commit -m "Initial project scaffold" || true

log "Git setup complete" "GIT"

echo "---------------"