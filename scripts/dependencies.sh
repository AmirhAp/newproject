#!/usr/bin/env bash

command_exists() {
  command -v "$1" >/dev/null 2>&1
}

install_tree() {
  if command_exists tree; then
    return 0
  fi

  log "'tree' is not installed. Trying to install it..." "DEPS"

  if command_exists brew; then
    brew install tree
  elif command_exists apt-get; then
    sudo apt-get update
    sudo apt-get install -y tree
  else
    log "Could not install 'tree'. No supported package manager found." "DEPS"
    return 1
  fi


  if command_exists tree; then
    log "'tree' installed successfully." "DEPS"
    return 0
  else
    log "Tried to install 'tree', but it is still unavailable." "DEPS"
    return 1
  fi
}

show_tree_or_warn() {
  local target_dir="${1:-.}"

  if install_tree; then
    tree -a -L 3 -I '.git/*|node_modules|__pycache__|*.svg|*.log|*.json' "$target_dir"
  else
    log "Skipping project tree output because 'tree' is not available." "DEPS"
  fi
}