---
name: capture
description: File a quick capture (idea, task, meeting note, contact detail) into the right place in a vault space with correct frontmatter. Use when the user says to capture, jot down, add a task, remember someone, or log something.
---

# Capture

1. **Find the space.** Use the space the user named or is working in. If that's unclear, ask. Never pick a space by guessing from content.
2. **Classify the item** using `_schema/space-layout.md`:
   - something to do → task (under its project if there is one, otherwise `tasks/`)
   - something about a person → `people/firstname-lastname.md` (create it from the template if missing, otherwise append under Interactions and update `last_contact`)
   - something that happened today → today's daily note, `notes/daily/YYYY-MM-DD.md`, under Log
   - unclear → `inbox/<slug>.md`
3. **Create from the template** in `_templates/` (or `spaces/<space>/_overrides/templates/` if one exists there). Fill in `created` and any frontmatter you know, and leave the rest empty rather than inventing values.
4. **Name the file** following `_schema/naming.md`.
5. **Link** related notes with relative markdown links, within the same space only.
6. Report what you created or changed, with the path.

Don't commit unless the user asks.
