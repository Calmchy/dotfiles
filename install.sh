#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"
config="$HOME/.config"
mkdir -p "$config"

for app in driftwm umbriel fastfetch rmpc; do
  src="$config/$app"
  dest="$repo/$app"

  if [ -L "$src" ]; then
    echo "skip $app: already a symlink"
    continue
  fi

  if [ -d "$src" ] && [ -n "$(find "$src" -lname '/nix/store/*')" ]; then
    echo "skip $app: managed by Nix/Home Manager"
    continue
  fi

  if [ -d "$src" ]; then
    if [ -e "$dest" ]; then
      mv "$src" "$src.backup.$(date +%s)"   # repo copy wins
    else
      mv "$src" "$dest"                     # first time: move into repo
    fi
  fi

  if [ -d "$dest" ]; then
    ln -s "$dest" "$src"
    echo "linked $app"
  else
    echo "skip $app: no config found"
  fi
done