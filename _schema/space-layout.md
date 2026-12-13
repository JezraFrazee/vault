# Space layout

Every space has the same top-level structure. It's PARA (Projects, Areas, Resources, Archive) plus capture, people and notes.

```
spaces/<space>/
  SPACE.md            # space metadata and local rules (read first)
  inbox/              # quick capture, sorted later
  projects/
    <project-slug>/
      README.md       # type: project
      tasks/          # type: task, one file each
      docs/           # anything else belonging to the project
  tasks/              # tasks with no project
  goals/              # type: goal, ongoing metrics that projects contribute to
  areas/
    <area-slug>/
      README.md       # type: area, an ongoing responsibility with no end date
  people/             # type: person, firstname-lastname.md
  notes/
    daily/            # type: daily, YYYY-MM-DD.md
    <slug>.md         # type: note
  resources/          # type: resource, reference material
  archive/            # finished projects/areas, moved here whole
  _overrides/         # optional: space-specific rules, templates, skills
    AGENTS.md
    templates/
    skills/
```

Empty folders hold a `.gitkeep` so the structure survives a clone.

Attachments (images, PDFs) go in an `attachments/` folder next to the note that uses them, so they move with their project when it's archived. Obsidian is configured to do this automatically.

## What goes where

- **Goal, project or area?** A goal is a metric to hit; a project ends; an area is a responsibility you keep up. Projects point to their goal with `goal:`.
- **Project or area?** A project ends; an area doesn't. "Launch the site" is a project. "Website" is an area.
- **Task location:** under its project if it has one, otherwise in `tasks/`.
- **People:** one note per person *per space*. If someone matters in two spaces, they get a note in each, and the notes never link to each other.
- **Archiving:** move the whole project or area folder to `archive/` and set `status: done` (or `dropped`).

## SPACE.md

The first file an agent reads in a space. Frontmatter:

```yaml
---
type: space
space: <space>            # matches the folder name
owner: <who owns this content>
host: <where the repo lives, e.g. github.com/<org>/vault-<space>>
sensitivity: personal | business | confidential
sync: git | git+obsidian-sync
---
```

The body says in plain words what the space is for, what must never leave it, and any rules that differ from the root `AGENTS.md`.
