# Shared skills

Agent skills that work in any space. Each skill is a folder with a `SKILL.md`.

- Skills must be generic: no names, employers or space details. They're public.
- Space-specific skills go in `spaces/<space>/_overrides/skills/`.
- `scripts/link-skills.sh` symlinks these into an agent's skills directory (Claude Code by default).

| Skill | What it does |
|---|---|
| [new-space](new-space/SKILL.md) | Scaffold a new space with the standard layout |
| [capture](capture/SKILL.md) | File a quick note, task or contact into the right place in a space |
| [weekly-review](weekly-review/SKILL.md) | Review a space's projects, tasks and inbox, and write a summary |
