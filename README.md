# vault

The shared base layer for a plain-file knowledge system: schema, templates, skills, agent instructions and Obsidian config. It holds no notes of its own.

Content lives in **spaces**: separate git repos cloned into `spaces/`. Each space is hosted on the account that owns its data, and this repo ignores them. A machine only has the spaces it is allowed to have, but every machine gets the same base layer.

```
vault/                  ← this repo (public, same everywhere)
  AGENTS.md             ← agent entry point
  CLAUDE.md             ← imports AGENTS.md
  _schema/              ← conventions: layout, frontmatter, naming
  _templates/           ← note templates (Obsidian core Templates plugin)
  _collections/         ← Obsidian Bases: Projects, Tasks, People, Goals, Inbox...
  _views/               ← dashboard notes: Inbox, Today, Upcoming
  _skills/              ← agent skills shared by every space
  scripts/              ← setup and maintenance scripts
  .obsidian/            ← shared Obsidian config (layout files ignored)
  spaces/               ← ignored; each subfolder is its own repo
    <space>/
```

## Rules

1. **Everything in this repo is public.** No names, employers, hostnames, secrets or personal details. If in doubt, it goes in a space.
2. **Content flows one way: from here into spaces.** Nothing gets copied between spaces, or from a space back into this repo.
3. **Spaces aren't named here.** `.gitignore` ignores `spaces/*` as a pattern, and docs say `<space>`.
4. **Space-specific changes go in the space**, in `spaces/<space>/_overrides/`, not in this repo.

## Setup on a new machine

```sh
git clone https://github.com/JezraFrazee/vault.git ~/vault
cd ~/vault

# on a machine that must not push here (e.g. a work machine):
git remote set-url --push origin DISABLED

# clone only the spaces this machine is allowed to have:
git clone <space-repo-url> spaces/<space>

# optional: link shared skills into every installed agent tool (Claude Code, Codex, Cursor...)
scripts/link-skills.sh --dry-run
scripts/link-skills.sh
```

Open `~/vault` as a vault in Obsidian, then on each machine:

- **Daily notes:** Settings → Daily notes. Set the folder to `spaces/<space>/notes/daily`, the date format to `YYYY-MM-DD`, and the template to `_templates/daily`. This setting is per machine (gitignored), so each machine writes dailies into its own main space.
- **Community plugins:** settings for Iconic are committed, but the plugin code isn't. Install Iconic from Community plugins once per machine. Obsidian Sync carries plugins to your other personal devices.

## Collections and views

`_collections/` holds Obsidian Bases that list notes by `type` (see `_schema/frontmatter.md`). They show notes from every space cloned on the current machine, so a work machine only ever lists work notes. The views in `_views/` are bookmarked dashboards built on them.

To start a new space, run `scripts/new-space.sh <name>`, then create its remote on the right account and push.

## Syncing

- **Git** is the source of truth and history for this repo and every space.
- **Obsidian Sync** (optional, personal devices only) can carry the whole vault folder in real time. Sync skips hidden folders, so `.git` folders stay local. Keep exactly one Synced machine as the git bridge that pulls and commits.
- `scripts/sync-all.sh` pulls this repo and every space.

See `_schema/` for the full conventions.
