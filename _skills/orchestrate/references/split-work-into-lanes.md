# Split Work into Lanes

Parallelize implementation across independent folders or modules with disjoint write ownership. Use only when agents can work without overlapping edits or changing the same coupled state.

Use one thread if agents would edit the same file or change the same shared contract or state. If a shared interface must change, settle it first and split only the work that remains independent afterward.

1. **Draw the boundary.** List each lane's writable paths, inputs, deliverable, and verification check. Assign shared files such as schemas, lockfiles, and migrations to one owner. Mark dependencies and run only independent lanes concurrently.
2. **Isolate the edits.** Start each independent lane in its own worktree from the agreed base. Give agents the shared contract and ownership map. Ask them to flag an out-of-lane edit as a blocker so the lead can resequence the work.
3. **Integrate deliberately.** Compare each diff with the ownership map, integrate in dependency order, and run checks across the combined result. Treat an unexpected overlap as a reason to revisit the split.
