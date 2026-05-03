#!/usr/bin/env bash
# new-skill.sh — scaffold a new standalone skill folder
# Usage:  ./new-skill.sh <skill-name>

set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ $# -lt 1 ]; then
  echo "usage: $0 <skill-name>" >&2
  exit 1
fi

NAME="$1"
DIR="$REPO_DIR/skills/$NAME"

if [ -e "$DIR" ]; then
  echo "error: $DIR already exists" >&2
  exit 1
fi

mkdir -p "$DIR"

cat > "$DIR/SKILL.md" <<EOF
---
name: $NAME
description: TODO — one-paragraph trigger description. Be specific about WHEN Claude should load this skill (file types, vendor names, task verbs, framework names). Vague descriptions cause mis-triggering or non-triggering.
---

# $NAME

TODO: what this skill teaches Claude.

## Key concepts

TODO

## How to use it

TODO

## Common pitfalls

TODO
EOF

cat > "$DIR/README.md" <<EOF
# $NAME skill

TODO: one-paragraph human description.

## Install

\`\`\`bash
# user-level (every project)
ln -s "\$PWD" ~/.claude/skills/$NAME

# or project-level
ln -s /path/to/this/folder /path/to/project/.claude/skills/$NAME
\`\`\`

## What's in here

- \`SKILL.md\` — skill definition Claude loads when triggered.

This skill is self-contained — drop the folder anywhere Claude looks for skills.
EOF

echo "created: $DIR"
echo "  edit:    $DIR/SKILL.md"
echo "  edit:    $DIR/README.md"
