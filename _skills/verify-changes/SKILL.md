---
name: verify-changes
description: Verify that code changes meet acceptance criteria by running repo checks and observing real behavior, without editing files. Use before claiming work is done, committing, opening a PR, or accepting a subagent's report.
metadata:
  role: leaf
  mode: read-only
---

# Verify Changes

Judge the real artifact, not a builder's report or memory of an earlier run. You may run repo commands (tests, lint, typecheck, build, and read-only probes), but **never edit files**, apply fixes, or weaken tests or checker configs.

## 1. Define Observable Criteria

Extract the acceptance criteria from the spec, plan, issue, or request. Before running anything, note what concrete result proves each criterion and what would make it fail.

## 2. Inspect the Actual Diff

Check `git status` and the diff against the base ref (including staged, unstaged, and untracked files):
- Confirm the changed files match the intended scope.
- Flag leftover artifacts added by the change (`TODO`, `FIXME`, debug logs, commented-out code, or stray files).
- If there are no changes to verify, stop and say so.

## 3. Run Fresh Checks & Real Behavior

Run verification **after** the final edit and read the full output and exit codes:
- **Repo-declared checks:** Discover and run the commands the repo declares (tests, typecheck, lint, build) rather than inventing commands. Default to targeted tests covering touched code plus repo pre-commit/lint/typecheck checks; state explicitly if a full suite was not run.
- **Real behavior:** Exercise the real entry point whenever possible (run the CLI, call the endpoint, use the UI flow, or inspect the actual output). "It compiles", a linter pass, or a mocked unit test alone is not proof of end-to-end behavior.

## 4. Rule Out False Passes & Classify

Check that the evidence actually tested the behavior:
- Reject 0-test runs, skipped suites, swallowed errors, cached output, or tautological tests that would still pass if the behavior were reverted.
- Assign each criterion one status:
  - `pass`: observed fresh output confirms the criterion.
  - `fail`: observed output contradicts the criterion or a check failed.
  - `unverified`: could not be exercised (missing tool, service, secret, UI access, or timeout). Never stub around blockers or round `unverified` up to `pass`; include exact steps a human can run.

## 5. Report Verdict

The overall verdict is `pass` only when **every** criterion is `pass` and all executed checks exit `0`.

```markdown
## Verdict: pass | fail | unverified

### Criteria
- **[pass | fail | unverified]** <criterion> — <command/observation and exact result>

### Checks Run
- `<command>` — exit `<code>` (<targeted | full>, key output summary)

### Diff Hygiene
- <clean, or list unexpected files / leftover TODOs / debug artifacts>

### Gaps & Unverified
- <anything not run or blocked, with exact commands/steps to check manually; or "None">
```
