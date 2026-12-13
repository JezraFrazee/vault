---
name: verify-code
description: Perform a read-only review of a code diff for spec adherence, bugs, and repository standards. Use when reviewing local changes, a branch, or a PR before committing or merging.
metadata:
  role: leaf
  mode: read-only
---

# Code Review

Strictly **read-only**: never edit files, commit, or apply fixes. Report only verified, high-signal findings. **"No findings" is a valid result**—resist nitpick gravity and skip style or formatting already enforced by linters.

## 1. Pin Scope & Restate Intent

1. Pin the diff range: the user's base ref, or the merge-base with the default branch (`git diff <base>...HEAD`), plus staged, unstaged, and untracked changes when reviewing local work. Confirm the ref resolves and the diff is non-empty; if empty, stop and say so.
2. Read full commit messages (`git log`, not `--oneline`) and find the originating spec, issue, or plan. Restate the change's intent in 1–2 sentences before judging.
3. Read the surrounding files and affected callers—not just diff hunks. Separate defects introduced by this change from pre-existing issues.

## 2. Review Two Separate Axes

Keep both axes separate so a clean result on one never hides failures on the other.

### Axis 1: Spec & Correctness ("Is it the right thing, and can it break?")
- **Spec fit:** Missing or partial requirements, requirements implemented wrong, or unrequested scope creep. Quote the spec when available; if no spec exists, state "no spec available" rather than inventing requirements.
- **Bugs that survive CI:**
  - Edge cases: null/empty inputs, boundary values, duplicates, off-by-one errors.
  - Error handling: swallowed errors, silent fallbacks, wrong exit codes or status handling.
  - State & concurrency: race conditions, non-atomic updates, stale reads, resource leaks.
  - Data & trust boundaries: SQL/command/template injection, auth/permission gaps, secret exposure, untrusted input handling.
  - Contracts & callers: broken API/CLI/type contracts, missed callers, forgotten enum/switch handlers across the codebase.
- **Tests:** Missing tests for new or changed behavior, or weak/tautological tests that assert implementation details instead of observable outcomes.

### Axis 2: Standards & Maintainability ("Is it built right for this repo?")
- **Repo standards first:** Check documented standards (`AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, coding-standards docs). Documented repo standards **always override** generic heuristics.
- **Design & simplicity (judgment calls):** Label heuristic concerns as *possible* (never hard violations): unnecessary wrappers or indirection, duplicated logic, scattered conditionals or repeated switches, speculative generality, unsafe casts/`any` hiding invariants, unhelpful comments, or lint/type suppressions hiding real correctness rules.

## 3. Filter & Verify Findings

- Re-read the cited `file:line` and callers to confirm every finding is reachable and real. Drop speculative or preference-only ("I would have done it differently") items.
- Deduplicate findings that share a root cause.
- Assign severity:
  - `blocker`: wrong behavior, missing requirement, data/security bug, or broken contract.
  - `major`: high-risk bug, missing test on core behavior, hard repo-standard breach, or clear structural regression.
  - `minor`: localized maintainability or clarity improvement worth considering.

## 4. Output Format

Report the two axes separately without blending them into a single combined score.

```markdown
## Scope & Intent
- **Range:** `<base>..<head>` (+ working tree if included)
- **Intent:** <1–2 sentence restatement>

## Spec & Correctness
- **[blocker | major | minor]** `path/to/file:line` — <what is wrong and trigger scenario>
  - **Evidence:** <code/spec quote or caller trace>
  - **Fix:** <smallest change that resolves it>
*(or "No findings.")*

## Standards & Maintainability
- **[hard breach | judgment call]** `path/to/file:line` — <cited repo rule or possible smell>
  - **Fix:** <concrete improvement>
*(or "No findings.")*

## Not Checked / Gaps
- <missing spec, runtime behavior not verified statically, or "None">

## Summary
- **Spec & Correctness:** <N findings (worst: ...)>
- **Standards & Maintainability:** <N findings (worst: ...)>
```
