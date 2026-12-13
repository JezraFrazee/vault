# Agent instructions

You are working in a plain-file vault. This root is a shared, **public** base layer. Content lives in `spaces/<space>/`, and each space is its own git repo with its own owner and access rules.

## Read order

1. This file.
2. `_schema/README.md` for layout, frontmatter and naming conventions.
3. `spaces/<space>/SPACE.md` for the space you're working in: who owns it, how sensitive it is, and any local rules.
4. `spaces/<space>/_overrides/AGENTS.md`, if it exists. A space's rules win over these.

If the task doesn't say which space, ask rather than guess.

## Boundaries (never break these)

- **Never copy, move, summarize or link content from one space into another.** That includes quoting, paraphrasing, and putting it in a commit message.
- **Never write space content into the root.** Anything outside `spaces/` is public. Don't put names, employers, clients, hostnames, people or project details in root files, commit messages or skills.
- **Never add secrets anywhere.** Refer to environment variable names instead.
- **Treat the root as read-only** unless asked to change shared conventions. Put space-specific rules, templates and skills in `spaces/<space>/_overrides/`.
- Each space has its own git repo. Run git commands inside the space folder, and never `git add` a space from the root.

## Where things go (inside a space)

| Thing | Location |
|---|---|
| Quick capture, unsorted | `inbox/` |
| Something with a goal and an end | `projects/<project-slug>/README.md` |
| A task | `projects/<project-slug>/tasks/<task-slug>.md`, or `tasks/` for tasks with no project |
| Ongoing responsibility | `areas/<area-slug>/README.md` |
| A person | `people/firstname-lastname.md` |
| Daily log | `notes/daily/YYYY-MM-DD.md` |
| Standalone note | `notes/<slug>.md` |
| Reference material | `resources/<slug>.md` |
| Finished project or area | move the whole folder to `archive/` |

Create notes from `_templates/` (or the space's `_overrides/templates/`) and fill in the frontmatter defined in `_schema/frontmatter.md`.

## Editing conventions

- File and folder names: lowercase kebab-case, ISO dates (`2026-12-13`).
- Links: standard markdown links with relative paths, e.g. `[Jane](../../people/jane-doe.md)`. Link only within the same space, or to root files.
- Change status by editing frontmatter, not by moving files. The one exception is archiving.
- Keep existing content; append or edit in place. Don't rewrite a note wholesale unless asked.
- Update `updated:` in frontmatter when you meaningfully change a note.

## Skills

Shared skills are in `_skills/`. Space-specific skills are in `spaces/<space>/_overrides/skills/`.
