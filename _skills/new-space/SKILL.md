---
name: new-space
description: Scaffold a new vault space (a separate git repo under spaces/) with the standard layout, SPACE.md and git setup. Use when asked to create, start or set up a new space.
---

# New space

1. Ask for the space name if it wasn't given. It should name who owns the content (`personal`, a business, an employer), in lowercase kebab-case.
2. From the vault root, run `scripts/new-space.sh <space>`. It creates `spaces/<space>/` with the folders from `_schema/space-layout.md`, a `SPACE.md` from `_templates/space.md`, and an initialized git repo.
3. Fill in `SPACE.md`: ask the user for owner, host, sensitivity and sync method. Don't guess sensitivity.
4. Commit inside the space: `git -C spaces/<space> add -A && git -C spaces/<space> commit -m "Initialize space"`.
5. Tell the user to create the remote repo `vault-<space>` on the account that owns this content, then run:
   `git -C spaces/<space> remote add origin <url> && git -C spaces/<space> push -u origin main`

Never mention the space name in any file outside `spaces/<space>/`.
