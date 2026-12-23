#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

tmp="$(mktemp)"
noctalia config export > "$tmp"
cp "$tmp" noctalia/config.toml
rm "$tmp"

git add .
git diff --cached --quiet || git commit -m "Update dotfiles"
git pull --rebase
git push
