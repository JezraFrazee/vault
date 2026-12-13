# Schema

The conventions every space follows, so templates, queries and agents work the same way everywhere.

- [space-layout.md](space-layout.md): folder structure inside a space, and what `SPACE.md` holds
- [frontmatter.md](frontmatter.md): note types and their properties
- [naming.md](naming.md): files, folders, dates, links
- [glossary.md](glossary.md): what goals, projects, tasks, areas and spaces mean here

## Changing the schema

The schema is shared by every space, so change it deliberately:

1. Edit it here, from a machine that can push to this repo.
2. Update the matching templates in `_templates/`.
3. If existing notes need migrating, do it space by space, inside each space's own repo.

If a space needs something different, document it in that space's `_overrides/` rather than forking the schema.
