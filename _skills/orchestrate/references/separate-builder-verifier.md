# Separate Builder + Verifier

Have one agent implement a non-trivial change and a second agent verify it in a fresh, read-only thread. Use as the default for medium-sized changes with a clear goal.

Keep simple tasks in a single thread. Use this pattern when a change is substantial enough that the builder's own checks should be independently confirmed.

1. **Brief the builder.** State the goal, scope, and observable acceptance criteria. Ask for the exact diff or commit and the checks they ran.
2. **Start a fresh verifier.** Give a second agent the original brief, base and candidate revisions, and access to the actual diff. Leave out the builder's reasoning and verdict. The verifier may inspect code and run safe checks but must not edit the implementation or publish changes.
3. **Require evidence.** For each criterion, ask the verifier to report `pass`, `fail`, or `unverified`, with an observed result or a concrete reason. A builder's report is not verification.
4. **Close the loop.** Send confirmed failures back to the builder. Recheck the affected criteria against the revised diff before accepting it, and disclose any criteria that remain unverified.
