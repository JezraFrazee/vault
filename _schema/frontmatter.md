# Frontmatter

Every note starts with YAML frontmatter. `type` is required and the other properties depend on it. Values are plain strings, dates or lists. Refer to other notes by **slug** (the file name without `.md`), not with wiki-links, so the files stay readable without Obsidian.

## Common to all types

| Property | Required | Format | Notes |
|---|---|---|---|
| `type` | yes | one of the types below | |
| `created` | yes | `YYYY-MM-DD` | |
| `updated` | no | `YYYY-MM-DD` | bump on meaningful edits |
| `tags` | no | list | lowercase kebab-case |

## Types

### project
| Property | Format | Values |
|---|---|---|
| `status` | string | `active`, `paused`, `done`, `dropped` |
| `area` | slug | the area it belongs to, if any |
| `due` | `YYYY-MM-DD` | optional |
| `completed` | `YYYY-MM-DD` | set when done |

### task
| Property | Format | Values |
|---|---|---|
| `status` | string | `todo`, `doing`, `waiting`, `done`, `dropped` |
| `project` | slug | empty if no project |
| `owner` | slug | a person slug, or `me` |
| `due` | `YYYY-MM-DD` | optional |
| `priority` | string | `high`, `normal`, `low` |
| `waiting_on` | slug | person slug, when `status: waiting` |
| `completed` | `YYYY-MM-DD` | set when done |

### area
| Property | Format | Values |
|---|---|---|
| `status` | string | `active`, `inactive` |
| `review` | string | how often to review: `weekly`, `monthly`, `quarterly` |

### person
| Property | Format | Notes |
|---|---|---|
| `name` | string | display name |
| `org` | string | |
| `role` | string | |
| `email` | string | optional |
| `last_contact` | `YYYY-MM-DD` | |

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

### space
See [space-layout.md](space-layout.md#spacemd).
