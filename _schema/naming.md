# Naming

## Files and folders
- Lowercase kebab-case: `quarterly-review.md`, `projects/site-relaunch/`.
- Dates are ISO: `2026-12-13`. Daily notes are named by date alone.
- People: `firstname-lastname.md`. Add a qualifier if two people share a name: `jane-doe-acme.md`.
- Root-level shared folders start with `_` (`_schema`, `_templates`, `_skills`) so they sort first and are clearly shared.
- No spaces or punctuation other than `-`, and no emoji. Names must work in every shell, OS and sync tool.
- Exception: `_collections/*.base` and `_views/*.md` use Title Case display names (`Open Questions.base`), because Obsidian shows the file name as the title in bookmarks and tabs.

## Links
- Use standard markdown links with relative paths: `[Jane Doe](../people/jane-doe.md)`.
- Link within a space, or to root files. Never link from one space to another: the target won't exist on machines that lack that space.
- In frontmatter, refer to notes by slug (`project: site-relaunch`).

## Repos
- Base layer: `vault`.
- Spaces: `vault-<space>`, cloned into `spaces/<space>`.
- Name a space after who owns its content, not after a topic. Use the employer's name, not `work`.
