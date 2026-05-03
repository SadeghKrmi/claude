# claude-config

My personal [Claude Code](https://docs.claude.com/en/docs/claude-code) configuration: skills, commands, agents, and settings, packaged so I (or anyone else) can install them on a new machine in one command.

## Layout

```
claude-config/
├── README.md
├── install.sh          ← symlinks everything into ~/.claude/
├── link-skill.sh       ← installs ONE skill into a project's .claude/skills/
├── new-skill.sh        ← scaffolds a new standalone skill folder
├── skills/             ← user-level skills (each subfolder is self-contained)
│   └── falcon-html/
├── commands/           ← user-level slash commands (.md files)
├── agents/             ← user-level subagents (.md files)
└── CLAUDE.md           ← global memory (optional; symlinked to ~/.claude/CLAUDE.md if present)
```

## Install on a new machine

```bash
git clone https://github.com/SadeghKrmi/claude.git ~/code/claude-config
cd ~/code/claude-config
./install.sh
```

`install.sh` symlinks the top-level dirs into `~/.claude/`. Existing files in `~/.claude/` with the same name are backed up to `*.bak` before symlinking — nothing is overwritten silently.

## Use one skill in a single project (without installing the whole config)

```bash
# from inside the project root
~/code/claude-config/link-skill.sh falcon-html
```

This creates `<project>/.claude/skills/falcon-html` as a symlink to `~/code/claude-config/skills/falcon-html/`. Project-scoped skills override user-scoped ones, so this works even if the global install isn't set up.

## Add a new skill

```bash
./new-skill.sh my-new-skill
```

Scaffolds `skills/my-new-skill/` with a `SKILL.md` template, a `README.md` template, and the right frontmatter. Edit, commit, push.

## Why each skill is self-contained

Every skill folder includes its own `README.md` and has no dependencies on other folders in this repo. That means:

- You can copy one skill folder into a project as a standalone unit.
- You can lift a skill out into its own GitHub repo later without untangling cross-references.
- Sharing one skill with someone doesn't require sharing the whole config.

## What's NOT in this repo (and why)

- **`settings.json`** — per-machine preferences (model, theme, allowlists). Different machines want different settings; conflating them creates noise.
- **`.credentials.json`, `sessions/`, `history.jsonl`, `projects/`, caches** — runtime state, often sensitive. Never commit.
- **MCP server configs with secrets** — keep those in `~/.claude/settings.local.json` (per-machine, not in git).

## Updating

Edit files inside `~/code/claude-config/` directly. Because the install uses symlinks, Claude reads the live files — no re-install needed. Commit and push when you're happy.
