# Claude Code Skill Loader

I had 95 skills loading into every Claude Code session. Ninety-five.

Most of them were Google Workspace recipes I touch maybe once a week. Dev framework guides for React and TypeScript when I'm writing PHP. Microsoft Teams integration I've never used. All of them eating context tokens on every single session, whether I needed them or not.

Claude Code doesn't have a way to turn skills off. You install them, they load. Every time. The only workaround people suggest is renaming the folder with an underscore. That's not a system, that's a hack.

So I built a loader.

## What it does

Move skills you don't need every day into `~/.claude/skills-inactive/`. A small meta-skill stays active and knows what's sitting in there. When you mention something that matches an inactive skill, like "export that to a Google Sheet," Claude reads the skill from disk, uses it, and moves it back to active for next session.

You don't ask for it. You don't type a command. You just talk normally and the right skill shows up.

```
You: "Export that customer data to a Google Sheet"

Claude: I pulled in the gws-sheets skill for this task and activated it
        for future sessions.
```

95 skills available. 21 loaded. Same results.

## The layout

```
~/.claude/
├── skills/                    # Loaded every session
│   ├── skill-loader/          # Always here
│   ├── debug-mode/
│   ├── frontend-design/
│   └── ... (daily drivers)
│
└── skills-inactive/           # On disk, zero cost
    ├── gws-sheets/
    ├── typescript-pro/
    └── ... (everything else)
```

## Install

```bash
mkdir -p ~/.claude/skills-inactive
mkdir -p ~/.claude/skills/skill-loader
curl -o ~/.claude/skills/skill-loader/SKILL.md \
  https://raw.githubusercontent.com/eppicservices/claude-skill-loader/main/SKILL.md

# Move what you don't need daily
mv ~/.claude/skills/gws-* ~/.claude/skills-inactive/
mv ~/.claude/skills/recipe-* ~/.claude/skills-inactive/
mv ~/.claude/skills/outlook-* ~/.claude/skills-inactive/
```

There's also an interactive setup script if you want to pick and choose:

```bash
curl -O https://raw.githubusercontent.com/eppicservices/claude-skill-loader/main/setup.sh
chmod +x setup.sh && ./setup.sh
```

## How it actually works

The Skill Loader's SKILL.md has a keyword-to-skill mapping table. You mention "Google Sheets" or "TypeScript" or "Outlook," Claude matches it, reads the SKILL.md straight from `~/.claude/skills-inactive/`, follows the guidance, then moves the skill folder to active so it's pre-loaded next time.

You can also just tell it what to do:

- **"load typescript-pro"** activates it
- **"unload devops-engineer"** deactivates it
- **"what skills are available?"** shows the catalog
- **"what's loaded?"** lists what's active

Edit the keyword map in `~/.claude/skills/skill-loader/SKILL.md` to add your own skills.

## Why I built it

Three open issues on the Claude Code repo asking for this. All locked, no solution.

- [#7336](https://github.com/anthropics/claude-code/issues/7336)
- [#15964](https://github.com/anthropics/claude-code/issues/15964)
- [#18497](https://github.com/anthropics/claude-code/issues/18497)

A built-in `disabled: true` flag in skill frontmatter would be better. This works until that exists.

## License

MIT

Built by [Curtis Epp](https://github.com/eppicservices) with Claude Code. Started when `/insights` showed 95 skills loading every session and most of them doing nothing.
