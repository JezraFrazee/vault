# Best of N

Run independent implementations of the same hard task in parallel worktrees and select the winner with a deterministic automated test or eval. Use only when the gate measures the requested outcome.

Use this for hard tasks with an objective automated gate. Use [council-of-models.md](council-of-models.md) for open-ended decisions that a test cannot settle.

1. **Set the gate first.** Define the automated commands, pass criteria, and any scoring or tie-break rule. Put the gate outside the attempts' write scope. Confirm it can distinguish success from failure on the behavior that matters. Set the attempt count and budget before launching.
2. **Run equivalent attempts.** Give all agents the same brief, constraints, and base revision. Start each in a separate worktree and keep their diffs and reasoning independent.
3. **Evaluate centrally.** Run the same gate on every candidate in the same environment. Disqualify failures and rank passing candidates by the stated rule. Report ties as ties and declare no winner if every candidate fails.
4. **Verify the selected diff.** Integrate only the selected passing candidate and rerun the gate on the integrated state. Report the outcomes and the reason for the selection.
