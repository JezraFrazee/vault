# Frontmatter

Every note starts with YAML frontmatter. `type` is required and the other properties depend on it. Property names are lowercase kebab-case. Refer to other notes by **slug** (the file name without `.md`), not with wiki-links, so the files stay readable without Obsidian.

Property types are registered in `.obsidian/types.json`. Keep that file in step with this one.

## Common to all types

| Property | Required | Format | Notes |
|---|---|---|---|
| `type` | yes | one of the types below | |
| `created` | yes | `YYYY-MM-DD` | |
| `updated` | no | `YYYY-MM-DD` | bump on meaningful edits |
| `tags` | no | list | lowercase kebab-case; `needs-review` puts a note in the Inbox view |
| `aliases` | no | list | other names for the note |

## Types

### goal
An ongoing metric that projects contribute to.

| Property | Format | Values |
|---|---|---|
| `status` | string | `active`, `achieved`, `dropped` |
| `area` | slug | optional |
| `metric` | string | how progress is measured |
| `target` | string | the value to hit |

### project
| Property | Format | Values |
|---|---|---|
| `status` | string | `active`, `paused`, `done`, `dropped` |
| `priority` | string | `high`, `normal`, `low` |
| `goal` | slug | the goal it contributes to, if any |
| `area` | slug | the area it belongs to, if any |
| `start-date` | `YYYY-MM-DD` | |
| `due-date` | `YYYY-MM-DD` | optional |
| `completed-date` | `YYYY-MM-DD` | set when done |
| `tasks` | list of slugs | optional; tasks also link back with `project` |
| `sub-projects` | list of slugs | optional |

### task
| Property | Format | Values |
|---|---|---|
| `done` | checkbox | `true` / `false` |
| `project` | slug | empty if no project |
| `priority` | string | `high`, `normal`, `low` |
| `due-date` | `YYYY-MM-DD` | optional |
| `blocked-by` | list | task slugs, or person slugs when waiting on someone |
| `sub-tasks` | list of slugs | optional |
| `completed-date` | `YYYY-MM-DD` | set when `done` becomes true |

### area
| Property | Format | Values |
|---|---|---|
| `status` | string | `active`, `inactive` |
| `review` | string | how often to review: `weekly`, `monthly`, `quarterly` |

### person
Notes with `type: person` or the `person` tag appear in the People collection.

| Property | Format | Notes |
|---|---|---|
| `name` | string | display name |
| `org` | string | |
| `role` | string | |
| `email` | string | optional |
| `last-contact` | `YYYY-MM-DD` | |

### daily
| Property | Format | Notes |
|---|---|---|
| `date` | `YYYY-MM-DD` | same as the file name |

### note
No extra properties.

### resource
| Property | Format | Notes |
|---|---|---|
| `source` | string | URL or citation |

### view
Dashboard notes in `_views/`. No extra properties.

### space
See [space-layout.md](space-layout.md#spacemd).
