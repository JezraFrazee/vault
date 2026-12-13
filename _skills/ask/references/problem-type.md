# Problem Type Classification

Classify **what kind of cognitive work** a task requires so downstream skills (planning, orchestration, model selection) can route it cleanly without mixing work type and difficulty.

## Types

Pick the **single primary type** for a unit of work. If a prompt spans multiple distinct phases (for example, *"figure out why X fails, fix it, and verify"*), represent it as an ordered list of stages rather than forcing one label.

| Type | Core Activity | Typical Output | Side-Effect Tier |
|---|---|---|---|
| `recon` | Locate files, trace callers/data flow, inspect logs or git history | Citations, call paths, factual inventory | Read-only |
| `research` | Synthesize docs, compare external options/libraries, answer open-ended questions | Tradeoff summary, cited recommendation | Read-only |
| `plan-design` | Scope requirements, design architecture, UX flows, wireframes, or phased plans | Spec, ADR, plan, or design artifact | Docs / design artifacts |
| `implement` | Write or refactor code, tests, scripts, configs, or migrations toward a defined goal | Code diff + local tests | Local writes |
| `debug` | Diagnose a broken or unexpected behavior by gathering runtime evidence and isolating the root cause | Root cause + minimal fix (or handoff to `implement`) | Read-only → local writes |
| `verify` | Run repo checks and exercise real behavior against explicit acceptance criteria | Pass / fail / unverified verdict with observed output | Read-only (executes checks) |
| `review` | Critically audit a diff, plan, or design for bugs, spec drift, security, and maintainability | Severity-ranked findings | Read-only |

## Optional Modifiers

Attach modifiers only when they materially affect tooling or model choice:
- `visual` — requires reading screenshots, Figma designs, or judging rendered UI layout/aesthetics.
- `large-context` — requires holding many files, long logs, or large specs in context simultaneously.
- `outward` — touches external state (pushing shared branches, PRs, tickets, deploys, messages).

## Classification Rules

1. **Separate diagnosis from implementation.** If the root cause is unknown, the first stage is `debug` (not `implement`). Once the cause is known, the fix is `implement`.
2. **Separate runtime proof from static audit.** Checking *"does it pass tests and work end-to-end?"* is `verify`; checking *"are there subtle bugs, security gaps, or design regressions in this diff?"* is `review`.
3. **Prefer stage sequences over blended labels.** Keep each stage atomic so an orchestrator can assign different models or fresh contexts per stage (for example, `implement` → `verify` → `review`).

## Examples

- *"Where does `PayoutSummary` get its currency formatting?"* → `stages: [recon]`
- *"Should we use Redis or Postgres for multi-region session state?"* → `stages: [research, plan-design]`
- *"The checkout modal stays blank after clicking Submit on mobile; find out why and fix it."* → `stages: [debug, implement, verify]`, `modifiers: [visual]`
- *"Review PR #1907 before I merge it."* → `stages: [review]`

## Output Format

```yaml
problem_type: <primary type>
stages: [<ordered list of types>]
modifiers: [<optional: visual, large-context, outward>]
rationale: <1 concise sentence>
```
