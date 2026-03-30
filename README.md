# Claude Code Skill Loader

I had 95 skills loading into every Claude Code session. Most of them were Google Workspace recipes I used once a week, dev framework guides for languages I wasn't even working in, and Microsoft tools I don't use. All of them eating context tokens, all the time.

Claude Code doesn't have a way to disable skills per-project or load them on demand. So I built one.

## What this does

Moves skills you don't need every session into `~/.claude/skills-inactive/`. A small meta-skill (the Skill Loader) stays active and knows what's in there. When you mention something that matches an inactive skill — like "export that to a Google Sheet" — Claude reads the skill from disk, uses it, and moves it back to active for next time.

You get the skill when you need it. Zero context cost when you don't.

```
You: "Export that customer data to a Google Sheet"

Claude: I pulled in the gws-sheets skill for this task and activated it
        for future sessions.
        [does the thing]
```

## The setup

```
~/.claude/
├── skills/                    # Loaded every session
│   ├── skill-loader/          # Always here — knows what's available
│   ├── debug-mode/
│   ├── frontend-design/
│   └── ... (your daily drivers)
│
└── skills-inactive/           # Sitting on disk, zero cost
    ├── gws-sheets/            # Pulled in when you say "spreadsheet"
    ├── typescript-pro/        # Pulled in when you say "TypeScript"
    └── ... (everything else)
```

## Install

```bash
# Create the inactive directory
mkdir -p ~/.claude/skills-inactive

# Drop in the skill loader
mkdir -p ~/.claude/skills/skill-loader
curl -o ~/.claude/skills/skill-loader/SKILL.md \
  https://raw.githubusercontent.com/eppicservices/claude-skill-loader/main/SKILL.md

# Move stuff you don't need every day
mv ~/.claude/skills/gws-* ~/.claude/skills-inactive/
mv ~/.claude/skills/recipe-* ~/.claude/skills-inactive/
mv ~/.claude/skills/outlook-* ~/.claude/skills-inactive/
```

Or use the interactive setup script:

```bash
curl -O https://raw.githubusercontent.com/eppicservices/claude-skill-loader/main/setup.sh
chmod +x setup.sh && ./setup.sh
```

It'll walk you through which categories to deactivate.

## How it works

The Skill Loader's SKILL.md has a keyword-to-skill mapping table. When you mention "Google Sheets" or "TypeScript" or "Outlook," Claude matches it to the right inactive skill, reads its SKILL.md directly from `~/.claude/skills-inactive/`, and follows the guidance — all in the current session.

Then it moves the skill to `~/.claude/skills/` so it's pre-loaded next time.

You can also just say:
- **"load typescript-pro"** — activates it
- **"unload devops-engineer"** — deactivates it
- **"what skills are available?"** — shows the catalog
- **"what's loaded?"** — lists active skills

### Customize the keyword map

Edit `~/.claude/skills/skill-loader/SKILL.md` and add your own mappings:

```markdown
| User mentions... | Load skill |
|-----------------|------------|
| my custom thing | `my-custom-skill` |
```

## Why this exists

Claude Code loads every skill description into context at session start. With 20 skills that's fine. With 95 it's not — you're burning tokens on Google Workspace recipes while debugging a Python script.

There's no official way to manage this. These issues have been open for a while:
- [#7336](https://github.com/anthropics/claude-code/issues/7336) — Lazy Loading for MCP Servers and Tools
- [#15964](https://github.com/anthropics/claude-code/issues/15964) — Lazy-Loading for Plugins and Skills
- [#18497](https://github.com/anthropics/claude-code/issues/18497) — On-demand/lazy loading for MCP servers

This is a workaround until something official lands.

## What you get

Going from 95 → 21 active skills in my setup:

| | Before | After |
|---|--------|-------|
| Skills loaded per session | 95 | 21 |
| Context used by skill descriptions | A lot | ~75% less |
| Skills available when needed | 95 | Still 95 |
| Manual work to access inactive skill | N/A | None (auto-detected) |

## License

MIT

## Credit

Built by [Curtis Epp](https://github.com/eppicservices) with Claude Code. Started when `/insights` showed 95 skills loading into every session and most of them doing nothing.
