#!/usr/bin/env bash
# install.sh — symlink claude-config dirs into ~/.claude/
# Backs up any existing file/dir to <name>.bak before linking.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="${HOME}/.claude"

mkdir -p "$TARGET_DIR"

# Items to link: each is "<source-relative-to-repo>:<target-relative-to-~/.claude>"
LINKS=(
  "skills:skills"
  "commands:commands"
  "agents:agents"
)

# CLAUDE.md is optional — only link it if present in the repo
[ -f "$REPO_DIR/CLAUDE.md" ] && LINKS+=("CLAUDE.md:CLAUDE.md")

link_one() {
  local src="$REPO_DIR/$1"
  local dst="$TARGET_DIR/$2"

  if [ ! -e "$src" ]; then
    echo "skip   $2  (source missing: $src)"
    return
  fi

  if [ -L "$dst" ]; then
    local current
    current="$(readlink "$dst")"
    if [ "$current" = "$src" ]; then
      echo "ok     $2  (already linked)"
      return
    fi
    echo "relink $2  (was -> $current)"
    rm "$dst"
  elif [ -e "$dst" ]; then
    local backup="${dst}.bak.$(date +%s)"
    echo "backup $2  -> $(basename "$backup")"
    mv "$dst" "$backup"
  else
    echo "link   $2"
  fi

  ln -s "$src" "$dst"
}

for entry in "${LINKS[@]}"; do
  src="${entry%%:*}"
  dst="${entry##*:}"
  link_one "$src" "$dst"
done

echo
echo "Done. ~/.claude/ now contains:"
ls -la "$TARGET_DIR" | grep -E '(skills|commands|agents|CLAUDE\.md)' || true
