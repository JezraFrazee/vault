# Model & Effort Selection

Single source of truth for turning classification inputs `(problem_type, complexity, modifiers, pattern_role)` into concrete `{ providerInstanceId, model, options }` delegation targets.

Validate against `orchestrator_capabilities` **once per thread** before the first `delegate_task`. If a selected provider or model is disabled or unavailable, stop and report it to the user instead of silently substituting.

---

## Decision Procedure

### 1. Map `(problem_type, pattern_role)` → Capability Profile

Match the cognitive demand of the stage—not just a generic "smartest model"—so fast recon stays fast, coding stays precise, and verification/review stay independent:

| `problem_type` / Role | Capability Profile | Why This Profile |
|---|---|---|
| `recon` (codebase search, `> 3` lookups, log/caller tracing) | `fast-recon` | High throughput + 1M context window finds needles quickly without burning flagship latency. |
| `research` (docs synthesis, option comparison, `large-context`) | `deep-research` | Strong synthesis across long documents and broad context windows. |
| `plan-design` (architecture, specs, UX/UI tradeoffs) | `architect-planner` | Strongest structured reasoning, product/UX judgment, and edge-case surfacing. |
| `implement` (features, refactors, tests, migrations) | `code-builder` | High code-edit reliability, disciplined tool use, clean minimal diffs. |
| `debug` (root-cause diagnosis, concurrency/state bugs) | `code-builder` *(or `architect-planner` if purely analytical)* | Strong hypothesis testing and code/runtime tracing; escalates effort cleanly. |
| `verify` (running checks, real behavior proof via `verify-changes`) | `independent-verifier` | Fast, thorough command execution from a **different model family** than `code-builder`. |
| `review` (read-only audit via `verify-code`) | `critical-reviewer` | Highest-precision bug/security/design detection from a **different model family** than `code-builder`. |
| Blind judge in `council-of-models` | `blind-judge` | Distinct fresh judge model to score anonymized proposals impartially. |

### 2. Apply `complexity` → Effort & Tier Rules

Start from the profile's default model in the **Model Roster** below, then scale by `complexity`:

| `complexity` | Effort Level | Tier Adjustment Rules |
|---|---|---|
| `low` | `low` *(or `medium` if model has no `low`)* | Prefer handling in the lead thread. If delegating `review` or `plan-design` at `low`, downgrade to `independent-verifier` (`claude-sonnet-5-5`) to save latency/cost. |
| `medium` | `medium` | Use the profile's default model. |
| `high` | `high` | Use the profile's default model (`verify` and `review` always run at `>= high` so subtle bugs aren't skimmed). |
| `xhigh` | `xhigh` *(cap at model's max supported value)* | Use full flagship model; if `prior_failure: yes`, consider escalating `codex` to `xhigh`/`max` or switching pattern to `best-of-n` / `council-of-models`. |

**Modifier adjustments:**
- `visual` → prefer `cursor` multimodal models (`claude-opus-5-5`, `claude-sonnet-5-5`, or `gemini-4-neon`) over text-first builders when inspecting screenshots/UI.
- `large-context` → pass `contextWindow: "1m"` on `cursor` models that support it (or pick `gemini-4-neon` / `gemini-4-carbon`).

### 3. Enforce Independence & Multi-Model Diversity

Two invariants protect against correlated blind spots:

1. **Builder ≠ Verifier/Reviewer family.** When `code-builder` is an OpenAI/Codex model (`gpt-6.2-sol`), both `independent-verifier` and `critical-reviewer` MUST come from a different family (Claude or Gemini). If the builder is Claude, verify/review with Codex or Gemini. After a multi-family `best-of-n`, select the post-integration verifier and reviewer from a family distinct from whichever attempt won (e.g., if `claude-opus-5-5` wins, verify with `gemini-4-neon` and review with `codex / gpt-6.2-sol` or `gemini-4-neon`).
2. **Multi-model panels use distinct families.**
   - **`council-of-models`** ([council-of-models.md](council-of-models.md)): 3 proposers from 3 distinct families + 1 separate fresh `blind-judge`.
   - **`best-of-n`** ([best-of-n.md](best-of-n.md)): for `N = 2` or `3`, mix at least 2 distinct families (e.g., `codex / gpt-6.2-sol` + `cursor / claude-opus-5-5`, optionally + `cursor / gemini-4-neon`) so attempts explore genuinely different approaches.
   - **`team-of-reviewers`** ([team-of-reviewers.md](team-of-reviewers.md)): default all lenses to `critical-reviewer`; on `xhigh` or security-critical PRs, mix families across lenses while still excluding the builder's family (e.g., security lens on `cursor / claude-opus-5-5` and edge-case/concurrency lens on `cursor / gemini-4-neon` when the builder is `codex / gpt-6.2-sol`).

---

## Model Roster (Edit Only Here When Models Change)

Verified against `orchestrator_capabilities`. Keep exact `providerInstanceId`, `model`, and option key names.

| Capability Profile | `providerInstanceId` | `model` | Effort Option Key | Supported Effort Values | Default Effort |
|---|---|---|---|---|---|
| `fast-recon` | `cursor` | `gemini-4-carbon` | `reasoning_effort` | `low`, `medium`, `high` | `medium` |
| `deep-research` | `cursor` | `gemini-4-neon` | `reasoning_effort` | `low`, `medium`, `high`, `xhigh` | `high` |
| `architect-planner` | `cursor` | `claude-opus-5-5` | `effort` | `low`, `medium`, `high`, `xhigh`, `max` | `high` |
| `code-builder` | `codex` | `gpt-6.2-sol` | `reasoningEffort` | `low`, `medium`, `high`, `xhigh`, `max`, `ultra` | `medium` (scales with complexity) |
| `independent-verifier` | `cursor` | `claude-sonnet-5-5` | `reasoning_effort` | `low`, `medium`, `high`, `xhigh`, `max` | `high` |
| `critical-reviewer` | `cursor` | `claude-opus-5-5` | `effort` | `low`, `medium`, `high`, `xhigh`, `max` | `high` |
| `blind-judge` | `cursor` | `claude-fable-5-2` | `effort` | `low`, `medium`, `high`, `xhigh`, `max` | `high` |

### Multi-Model Panel Defaults

- **Proposer / Attempt A:** `codex` / `gpt-6.2-sol` (`{"reasoningEffort": "high"}`)
- **Proposer / Attempt B:** `cursor` / `claude-opus-5-5` (`{"effort": "high"}`)
- **Proposer / Attempt C:** `cursor` / `gemini-4-neon` (`{"reasoning_effort": "high"}`)
- **Blind Judge:** `cursor` / `claude-fable-5-2` (`{"effort": "high"}`) — anonymized proposals, fresh thread

*(Note: `gemini-4-carbon` caps at `high`—if a `recon` step ever escalates to `xhigh`, promote to `gemini-4-neon` with `{"reasoning_effort": "xhigh"}`.)*

---

## Worked Examples

**Example 1 — Medium feature (`separate-builder-verifier` + single `verify-code`)**
- Inputs: `stages: [implement, verify, review]`, `complexity: medium`
- Targets:
  - Builder (`implement`, `medium`): `codex` / `gpt-6.2-sol` / `{"reasoningEffort": "medium"}`
  - Verifier (`verify`, floor `high`): `cursor` / `claude-sonnet-5-5` / `{"reasoning_effort": "high"}`
  - Reviewer (`review`, floor `high`): `cursor` / `claude-opus-5-5` / `{"effort": "high"}`

**Example 2 — Hard visual UI bug (`debug` → `implement` → `verify`)**
- Inputs: `stages: [debug, implement, verify]`, `complexity: high`, `modifiers: [visual]`
- Targets:
  - Debugger (`debug`, `high`, `visual`): `cursor` / `claude-opus-5-5` / `{"effort": "high"}`
  - Builder (`implement`, `high`): `codex` / `gpt-6.2-sol` / `{"reasoningEffort": "high"}`
  - Verifier (`verify`, `high`, `visual`): `cursor` / `claude-sonnet-5-5` / `{"reasoning_effort": "high"}`

**Example 3 — Stuck flaky test (`best-of-n`, `prior_failure: yes`)**
- Inputs: `stages: [implement, verify]`, `complexity: xhigh`, `deterministic_gate: yes`
- Targets:
  - Attempt A (worktree 1): `codex` / `gpt-6.2-sol` / `{"reasoningEffort": "xhigh"}`
  - Attempt B (worktree 2): `cursor` / `claude-opus-5-5` / `{"effort": "xhigh"}`
  - Central gate + final verifier: `cursor` / `claude-sonnet-5-5` / `{"reasoning_effort": "high"}`
