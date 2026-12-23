#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"
config="$HOME/.config"
mkdir -p "$config"

for dir in "$repo"/.config/*/; do
  [ -d "$dir" ] || continue
  app="$(basename "$dir")"
  src="$config/$app"
  dest="$repo/.config/$app"

  if [ -L "$src" ]; then
    target="$(readlink "$src")"
    if [ "$target" = "$dest" ]; then
      echo "ok $app: already linked"
    elif [ -d "$dest" ] && { [ ! -e "$src" ] || [[ "$target" == "$repo"/* ]]; }; then
      ln -sfn "$dest" "$src"
      echo "relinked $app"
    else
      echo "skip $app: links to $target"
    fi
    continue
  fi

  if [ -d "$src" ] && [ -n "$(find "$src" -lname '/nix/store/*')" ]; then
    echo "skip $app: managed by Nix/Home Manager"
    continue
  fi

  if [ -d "$src" ]; then
    if [ -e "$dest" ]; then
      mv "$src" "$src.backup.$(date +%s)"
    else
      mkdir -p "$repo/.config"
      mv "$src" "$dest"
    fi
  fi

  if [ -d "$dest" ]; then
    ln -s "$dest" "$src"
    echo "linked $app"
  else
    echo "skip $app: no config found"
  fi
done