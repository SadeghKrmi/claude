#!/usr/bin/env bash
# link-skill.sh — symlink ONE skill from this repo into the current project's .claude/skills/
# Usage:  /path/to/claude-config/link-skill.sh <skill-name> [project-dir]
#
# If project-dir is omitted, uses $PWD.
# Project-scoped skills (<project>/.claude/skills/) override user-scoped ones.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ $# -lt 1 ]; then
  echo "usage: $0 <skill-name> [project-dir]" >&2
  echo "available skills:" >&2
  ls "$REPO_DIR/skills" 2>/dev/null | sed 's/^/  /' >&2
  exit 1
fi

SKILL="$1"
PROJECT_DIR="${2:-$PWD}"
SRC="$REPO_DIR/skills/$SKILL"
DST_DIR="$PROJECT_DIR/.claude/skills"
DST="$DST_DIR/$SKILL"

if [ ! -d "$SRC" ]; then
  echo "error: skill '$SKILL' not found at $SRC" >&2
  echo "available skills:" >&2
  ls "$REPO_DIR/skills" 2>/dev/null | sed 's/^/  /' >&2
  exit 1
fi

mkdir -p "$DST_DIR"

if [ -L "$DST" ]; then
  current="$(readlink "$DST")"
  if [ "$current" = "$SRC" ]; then
    echo "ok: $DST already links to $SRC"
    exit 0
  fi
  echo "relink: $DST (was -> $current)"
  rm "$DST"
elif [ -e "$DST" ]; then
  backup="${DST}.bak.$(date +%s)"
  echo "backup: $DST -> $(basename "$backup")"
  mv "$DST" "$backup"
fi

ln -s "$SRC" "$DST"
echo "linked: $DST -> $SRC"
