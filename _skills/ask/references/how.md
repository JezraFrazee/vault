# How

Explore the codebase (read-only) to answer "how does X work?", code walkthroughs before changing something, and placement, ownership, or layering questions ("where should this live?", "which package owns this?", "is this the right layer?").

If the scope is ambiguous, state your interpretation upfront and explore so the user can redirect if needed.

## Approach

Write an architectural explanation aimed at a senior engineer unfamiliar with this area so they walk away with a solid mental model and can start working in it confidently:

1. **Trace the real runtime path** — entry points, data/control flow, key state transitions, and boundaries across modules or packages.
2. **Explain ownership & layering** — which module owns which responsibility, invariants that callers rely on, and where new code naturally belongs.
3. **Ground every claim in code** — cite real file paths and symbols rather than hand-waving.
4. **Stay read-only** — do not edit application files. (Use [why.md](why.md) when the question is about historical rationale rather than current behavior.)
