# Team of Reviewers

Finish a large PR or risky change with parallel read-only reviewers, each assigned one lens such as UX, simplicity, edge cases, or security. Use when distinct review concerns warrant dedicated attention.

Use this as the final review for a large or risky change. Choose lenses based on the actual diff.

1. **Fix the scope.** Give every reviewer the same base and head revisions, diff, acceptance criteria, and relevant context. Assign one lens per reviewer, with a short question such as “Where could a user get stuck?” or “Which boundary conditions could produce incorrect results?”
2. **Review independently.** Run the reviewers in parallel with read-only access. Keep other reviewers' findings out of their threads. Require each finding to name the file and line, the scenario, the impact, and the evidence. Ask reviewers to identify anything in their lens they could not verify.
3. **Triage together.** Validate findings against the actual diff, deduplicate by root cause, and prioritize by user impact and likelihood. Send confirmed fixes to the builder and recheck the affected behavior on the final revision.
