# falcon-html skill

Teaches Claude to work with the **Falcon HTML admin/dashboard template** (Bootstrap 5-based, by ThemeWagon) — class conventions, drop-in integration without Gulp, theming via CSS variables, and where to find canonical examples.

## What's in here

- `SKILL.md` — the skill definition Claude loads when triggered (frontmatter + main guide).
- `reference.md` — extended reference (vendor list, theme.js architecture, full CSS variable map, layout variants, framework integration recipe). Loaded on demand from SKILL.md.

This skill is **self-contained** — no dependencies on other skills or files. Drop the folder anywhere Claude looks for skills and it works.

## Install

Pick **one** of these depending on scope:

### A. Make it available in every project on your machine

```bash
mkdir -p ~/.claude/skills
ln -s "$PWD" ~/.claude/skills/falcon-html
```

(or copy the folder if you don't want a symlink)

### B. Make it available only in one project

```bash
cd /path/to/your/project
mkdir -p .claude/skills
ln -s /path/to/this/folder .claude/skills/falcon-html
```

Project-scoped skills override user-scoped ones with the same name.

### C. As a git submodule of your project

```bash
cd /path/to/your/project
git submodule add https://github.com/SadeghKrmi/claude.git .claude/_claude-config
ln -s ../_claude-config/skills/falcon-html .claude/skills/falcon-html
```

## When this skill triggers

Claude loads it when you mention Falcon, ThemeWagon's admin template, or ask about adapting Falcon HTML pages, customizing Falcon colors, or wiring its CSS/JS into a project. See the `description` field in `SKILL.md` for the exact trigger language.

## What it does NOT include

- The Falcon template files themselves (you provide those — ThemeWagon's distribution).
- Anything specific to one web framework (Django/Flask/Rails). The skill explains the integration pattern in framework-neutral terms.
