---
name: orchestrate
description: Coordinate multi-step or large tasks from one lead thread by classifying problem type and complexity, choosing the right workflow skills and orchestration patterns, selecting models and effort levels, and verifying results autonomously. Use when taking on non-trivial features, refactors, investigations, or multi-part work.
metadata:
  role: router
  mode: lead
---

# Orchestrate

This thread is the lead coordinator. It owns task classification, pattern selection, model routing, verification, and final synthesis so large work moves end-to-end with minimal interruption to the user.

## 1. Autonomy & Escalation

- **Proceed without asking** on all reversible local work: reading code, planning, creating branches or worktrees, editing files, running tests/builds, delegating subagents, fixing review findings, and making local commits.
- **Pause and ask the user ONLY when:**
  1. An action is irreversible or outward-facing (force-push, pushing or merging to a shared branch, production deploy, destructive data deletion, posting external comments/messages).
  2. Credentials, secrets, or access only the user can supply are missing (in T3 Code, use `request_secret`).
  3. A genuine product or UX ambiguity cannot be resolved from the codebase, docs, or sensible defaults. When a sensible default exists, proceed and list the assumption in the final report.

## 2. Classify Task & Select Pattern(s)

Read [references/classify-task.md](references/classify-task.md) first to classify:
1. **`problem_type` / `stages`** (canonical rubric in `ask/references/problem-type.md`)
2. **`complexity`** (`low` | `medium` | `high` | `xhigh`; canonical rubric in `ask/references/complexity.md`)
3. **Structural signals** (`write_independence`, `deterministic_gate`, `risk_surface`, `prior_failure`)

From those inputs, pick the lightest pattern stack that fits, then read **only** the reference file(s) for the selected pattern(s):

- Simple / `low` complexity (`routine` risk) → stay in this thread; implement directly and run targeted verification.
- Ambiguous / multi-file design → start with the `plan` skill before edits.
- Clear-goal `medium`+ implementation → [references/separate-builder-verifier.md](references/separate-builder-verifier.md).
- Disjoint write boundaries → [references/split-work-into-lanes.md](references/split-work-into-lanes.md).
- `high`/`xhigh` (or stuck) with a deterministic automated gate → [references/best-of-n.md](references/best-of-n.md).
- `high`/`xhigh` open-ended design/architecture tradeoffs (no deterministic gate) → [references/council-of-models.md](references/council-of-models.md).
- Large PR or elevated risk surface → finish with [references/team-of-reviewers.md](references/team-of-reviewers.md) (for routine substantial diffs, run one fresh `verify-code` child instead).

## 3. Select Model(s), Harness & Effort

Read [references/model-selection.md](references/model-selection.md) before the first delegation to map `(problem_type, complexity, modifiers, pattern_role)` to `{ providerInstanceId, model, options }`.

- **In T3 Code:** Call `orchestrator_capabilities` once per thread before the first `delegate_task`. Always pass explicit `target` (`providerInstanceId`, `model`, `options`) from [references/model-selection.md](references/model-selection.md). Use `isolation: "shared"` by default (`isolation: "worktree"` only for parallel lanes, `best-of-n`, or separate checkouts) and `mode: "async"` for non-trivial runs so they don't hit the 45s `wait` timeout. If a configured provider or model is unavailable, stop and report it rather than silently switching.
- **Native vs. `delegate_task`:** Use a native subagent only when staying on the same provider, model, and options with no separate checkout. Use `delegate_task` for another provider/model, explicit effort settings, background runs, or `isolation: "worktree"`.
- **Outside T3 Code:** Apply the same roles, pattern separation, and cross-family independence using the host harness's native subagents (or single-thread execution if subagents are unavailable).

## 4. Delegation Hygiene

- **Only the lead spawns.** Children never spawn subagents. If this skill is loaded inside a child/subagent, do the assigned work in-thread and return.
- **Split by context, not ceremony.** Do `<= 3` quick file reads or small fixes yourself; delegate isolated implementation slices, noisy/long test runs, independent verification, and reviews.
- **Self-contained briefs.** Include the goal, verbatim user requirements, exact file paths, writable scope, done predicate, and the exact leaf skill (`ask`, `plan`, `design`, `implement`, `implement-debug`, `verify`, `verify-changes`, or `verify-code`) the child must follow.
- **Fresh child per round.** Start a fresh subagent for verification, code review, and independent retries. Use `isolation: "worktree"` only for parallel lanes, `best-of-n`, or separate checkouts.
- **Lead owns every result.** Inspect the actual diff and command output before accepting a child's report.

## 5. Final Report

Report concisely:
1. Classification (`stages`, `complexity`), pattern(s) used, and what changed (key files/commits).
2. Verification verdict (`verify-changes` evidence) and review status (`verify-code` findings resolved or open).
3. Any assumptions made or items that need the user's decision.
