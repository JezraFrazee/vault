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

### Engineering workflow

| Skill | What it does |
|---|---|
| [ask](ask/SKILL.md) | Read-only investigation: how code works, why it changed, impact and difficulty |
| [plan](plan/SKILL.md) | Research, ask questions and save an implementation plan before coding |
| [design](design/SKILL.md) | Sitemaps, wireframes, mockups (placeholder) |
| [implement](implement/SKILL.md) | Write code: coding, debugging, TDD references (placeholder) |
| [implement-debug](implement-debug/SKILL.md) | Debug with a local log endpoint and instrumented code |
| [orchestrate](orchestrate/SKILL.md) | Lead a large task: classify it, pick workflows and models, verify results |
| [verify](verify/SKILL.md) | Read-only check or grading against criteria |
| [verify-changes](verify-changes/SKILL.md) | Confirm changes meet acceptance criteria by running checks |
| [verify-code](verify-code/SKILL.md) | Read-only review of a diff for spec adherence and bugs |
| [skill-creator](skill-creator/SKILL.md) | Create, test and improve skills (Anthropic, Apache 2.0; see its LICENSE.txt) |

The engineering skills came from the earlier private `skills` repo, which is now an archive. Edit them here.
