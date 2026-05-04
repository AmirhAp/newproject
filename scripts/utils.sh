#!/usr/bin/env bash

LOG_FILE="bootstrap.log"

log() {
  local massage="${1:-}"
  local tag="${2:-INFO}"

  echo "[$tag]   [$(date '+%H:%M:%S')]   $massage " | tee -a "$LOG_FILE"
}


run() {
  log "Running: $*"
  "$@" 2>&1 | tee -a "$LOG_FILE"
}


ensure_dir() {
  if [ ! -d "$1" ]; then
    log "Creating directory: $1"
    mkdir -p "$1"
  else
    log "Directory already exists: $1"
  fi
}


ensure_file() {
  if [ ! -f "$1" ]; then
    log "Creating file: $1"
    touch "$1"
  else 
    log "file already exists: $1"
  fi
}