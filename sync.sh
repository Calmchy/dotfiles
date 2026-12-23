#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

file=".config/noctalia/config.toml"

# stop if Noctalia isn't reading from this repo, so nothing gets overwritten
if [ ! "$HOME/.config/noctalia" -ef .config/noctalia ]; then
  echo "Noctalia is not linked. Run: bash install.sh" >&2
  exit 1
fi

tmp="$(mktemp)"
noctalia config export > "$tmp"
cp "$tmp" "$file"
rm "$tmp"

git add -A
git diff --cached --quiet || git commit -m "Update dotfiles"
git pull --rebase
git push