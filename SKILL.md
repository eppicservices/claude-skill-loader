# Skill Loader

Manages inactive skills stored in `~/.claude/skills-inactive/`. Skills only fully "load" at session start, but you can use inactive skills in the current session by reading their SKILL.md directly.

## Behavior

### Auto-detect (proactive)
When the user's request matches an inactive skill's domain, **don't wait to be asked**:
1. Read the skill's SKILL.md from `~/.claude/skills-inactive/{skill-name}/SKILL.md`
2. Follow its guidance to complete the task in the current session
3. Move it to `~/.claude/skills/` so it's pre-loaded next session
4. Tell the user: "I pulled in the `{skill-name}` skill for this task and activated it for future sessions."

### Keyword → Skill mapping

Customize this table with your own skills. When the user mentions keywords in the left column, auto-load the corresponding skill.

| User mentions... | Load skill |
|-----------------|------------|
| Google Sheets, spreadsheet, Sheet data | `gws-sheets` or relevant `recipe-*` |
| Google Docs, document | `gws-docs` or `gws-docs-write` |
| Google Drive, upload file, shared drive | `gws-drive` or `gws-drive-upload` |
| Google Slides, presentation | `gws-slides` |
| Google Forms, form responses | `gws-forms` |
| Gmail filter, forward email, label emails | relevant `recipe-*` |
| Google Tasks, task list | `gws-tasks` |
| Calendar events from sheet, recurring event | relevant `recipe-*` |
| Outlook, Microsoft 365, Office | `outlook-mail` or `outlook-calendar` |
| Teams, Microsoft Teams | `teams` |
| TypeScript, generics, type guards, tRPC | `typescript-pro` |
| React, Next.js, RSC, server components | `react-best-practices` or `nextjs-skills` |
| PostgreSQL tuning, query optimization | `pg-aiguide` |
| Apps Script, clasp, Google script | `appscript` |
| Standup report, meeting prep, weekly digest | relevant `gws-workflow-*` |

### Manual commands
- "load {skill}" → move from `~/.claude/skills-inactive/` to `~/.claude/skills/`
- "unload {skill}" → move from `~/.claude/skills/` to `~/.claude/skills-inactive/`
- "what skills are available?" → list the inactive catalog
- "what's loaded?" → run `ls ~/.claude/skills/`

## Inactive Skills Catalog

Update this section to reflect your own inactive skills. Format:

```
### Category Name (count)
`skill-name` — One-line description | `skill-name` — Description | ...
```

### Example catalog

#### Google Workspace (26 skills)
`gws-calendar` `gws-docs` `gws-drive` `gws-sheets` `gws-slides` `gws-tasks` `gws-forms` ...

#### Development (4 skills)
`typescript-pro` — Advanced TypeScript | `react-best-practices` — React/Next.js perf | `nextjs-skills` — Next.js patterns | `pg-aiguide` — PostgreSQL tuning

#### Communication (3 skills)
`outlook-calendar` — Outlook events | `outlook-mail` — Outlook email | `teams` — MS Teams messages
