---
name: weekly-review
description: Review one vault space - inbox, active projects, open and overdue tasks, stale areas - and write a review note. Use when asked for a weekly review, status check, or "what's on my plate" for a space.
---

# Weekly review

Work in one space at a time. Never combine spaces in one review.

1. **Inbox:** list everything in `inbox/`. For each item, suggest where it belongs (see `_schema/space-layout.md`). Move items only if the user agrees.
2. **Projects:** for every `projects/*/README.md` with `status: active`, report:
   - open tasks (`done: false`), with any overdue `due-date` flagged
   - tasks with `blocked-by` set, and what or who they're blocked on
   - projects with no task changes in the last 14 days (check `updated` or file modification dates)
3. **Loose tasks:** the same checks for `tasks/`.
4. **Areas:** areas whose `review` cadence has passed since their `updated` date.
5. **Goals:** active goals with no active project pointing to them (`goal:`).
6. **People:** people with `last-contact` older than 60 days who appear in active projects.
7. **Write the review** to `notes/YYYY-MM-DD-weekly-review.md` (`type: note`, `tags: [review]`). Start with a short summary of what needs attention, then the sections above.

Report the path and the top three things needing attention.
