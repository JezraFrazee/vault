# Task & Pattern Classification

Turn an incoming request into a concrete **stage sequence + orchestration pattern stack** before spawning any subagent. Keep ceremony proportional to real risk: the lightest pattern that gives reliable evidence wins.

## Step 1: Classify the Work (2 Orthogonal Axes)

Read the canonical rubrics when in doubt (in `ask/references/problem-type.md` and `ask/references/complexity.md`), or apply the compact definitions below:

- **`problem_type` / `stages`**: ordered subset of `recon`, `research`, `plan-design`, `implement`, `debug`, `verify`, `review` (+ optional modifiers: `visual`, `large-context`, `outward`).
- **`complexity`** (highest signal wins across scope, ambiguity, coupling/risk, verifiability; bump `+1` after a failed attempt): `low` | `medium` | `high` | `xhigh`.

## Step 2: Check 4 Structural Signals

Complexity alone does not pick the pattern—how the work is structured matters just as much:

| Structural Signal | Question to Answer | Values |
|---|---|---|
| **`write_independence`** | Can subtasks edit disjoint files/modules without touching a shared contract or state? | `coupled` \| `disjoint` |
| **`deterministic_gate`** | Does an automated test/eval exist (outside the builder's write scope) that objectively proves the desired outcome? | `yes` \| `no` |
| **`risk_surface`** | Does the diff touch security/auth, payments/data migrations, public APIs, shared core primitives, or a large multi-PR surface? | `routine` \| `elevated` |
| **`prior_failure`** | Did a standard attempt already fail or stall on this task? | `no` \| `yes` |

## Step 3: Select Pattern(s)

Evaluate from lightest to heaviest. Load only the reference file(s) for the pattern(s) you actually select.

| Condition | Pattern | Reference | Why |
|---|---|---|---|
| `complexity: low` (and `risk_surface: routine`) | **Single-thread** | *(none — stay in lead thread)* | Delegation overhead exceeds task cost; implement and verify directly. |
| Ambiguous scope, multi-file refactor, or `plan-design` stage before `implement` | **Plan first** | `plan` skill | Aligning architecture and edge cases before edits avoids rework. |
| `implement` / `debug` at `medium`+ complexity with a clear goal | **Separate Builder + Verifier** | [separate-builder-verifier.md](separate-builder-verifier.md) | Default quality gate: a fresh read-only verifier eliminates builder confirmation bias. |
| Multiple independent implementation slices with `write_independence: disjoint` | **Split Work into Lanes** | [split-work-into-lanes.md](split-work-into-lanes.md) | Parallel worktrees cut wall-clock time without merge conflicts. |
| `complexity: high` or `xhigh` (or `prior_failure: yes`) **AND** `deterministic_gate: yes` | **Best of N** | [best-of-n.md](best-of-n.md) | Parallel independent attempts judged by an objective gate outperform linear retries. |
| `complexity: high` or `xhigh` open-ended `plan-design` / `research` **AND** `deterministic_gate: no` | **Council of Models** | [council-of-models.md](council-of-models.md) | Diverse proposals + blind judging uncover tradeoffs no single model sees alone. |
| Substantial diff touching shared behavior (`risk_surface: routine`) | **Single `verify-code` pass** | `verify-code` skill | One fresh reviewer catches bugs and spec drift cheaply. |
| Large PR or `risk_surface: elevated` | **Team of Reviewers** | [team-of-reviewers.md](team-of-reviewers.md) | Dedicated parallel lenses (security, edge cases, UX, simplicity) prevent shallow single-pass audits. |

## Composition Rules (Combining Patterns Cleanly)

Patterns compose **across stages**—rarely on the same stage:

- **Standard medium feature:** `separate-builder-verifier` → single `verify-code` pass (if diff is substantial).
- **Large multi-module feature:** `plan` → `split-work-into-lanes` (settle shared contract first) → `separate-builder-verifier` on integrated result → `team-of-reviewers`.
- **Hard ambiguous architecture + build:** `council-of-models` (settle design) → `separate-builder-verifier` (or `best-of-n` if a deterministic gate exists) → `verify-code`.
- **Stuck hard bug with failing repro test:** `debug` (isolate repro) → `best-of-n` (gated by the failing test) → `verify-changes`.

**Avoid these combinations:**
- Never run `best-of-n` and `council-of-models` on the *same* decision (`deterministic_gate: yes` → `best-of-n`; `no` → `council-of-models`).
- Never use `split-work-into-lanes` when lanes share mutable interfaces—settle the contract in one thread first, then split only the disjoint remainder.
- Never delegate `low`-complexity work (`<= 3` files, routine risk) unless context isolation itself is needed (e.g., noisy log parsing).

## Examples

1. **Tiny high-risk fix:** *"Fix a token-refresh race condition in 5 lines of auth middleware."*
   - `stages: [debug, implement, verify, review]`, `complexity: high`, `write_independence: coupled`, `deterministic_gate: yes`, `risk_surface: elevated`
   - **Patterns:** `separate-builder-verifier` (or `best-of-n` if first fix fails) → `team-of-reviewers` (security + concurrency lenses).
2. **Wide mechanical refactor:** *"Rename `userId` to `accountId` across 35 TypeScript files."*
   - `stages: [implement, verify]`, `complexity: medium`, `write_independence: coupled`, `deterministic_gate: yes`, `risk_surface: routine`
   - **Patterns:** `separate-builder-verifier` (no `plan`, no `council`, no `team-of-reviewers`).
3. **Architecture decision:** *"Should we move session state from Redis to Postgres for multi-region?"*
   - `stages: [research, plan-design]`, `complexity: high`, `deterministic_gate: no`, `risk_surface: elevated`
   - **Patterns:** `council-of-models`.
4. **3-module feature:** *"Add Payouts summary card, activity table, and CSV export across three disjoint directories."*
   - `stages: [plan-design, implement, verify, review]`, `complexity: high`, `write_independence: disjoint`, `risk_surface: elevated`
   - **Patterns:** `plan` → `split-work-into-lanes` → `separate-builder-verifier` → `team-of-reviewers`.

## Output Format (Lead Scratchpad)

Write a compact classification block before your first delegation so model selection in [model-selection.md](model-selection.md) has explicit inputs:

```yaml
stages: [<ordered problem types>]
complexity: low | medium | high | xhigh   # per-stage override if stages differ
modifiers: [<optional>]
structural:
  write_independence: coupled | disjoint
  deterministic_gate: yes | no
  risk_surface: routine | elevated
  prior_failure: no | yes
patterns: [<ordered pattern stack>]
```
