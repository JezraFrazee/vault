# Complexity Classification

Classify **how hard and risky** a task is to get right on a 4-tier scale (`low`, `medium`, `high`, `xhigh`).

File count alone is a bad proxy for complexity: a 2-line race condition in auth middleware is `high`, while renaming a symbol across 35 strictly typed files is `low` or `medium`. Score the task on four observable signals instead.

## Signal Rubric

| Signal | `low` | `medium` | `high` | `xhigh` |
|---|---|---|---|---|
| **Scope & blast radius** | Single file or `<= 3` tightly local files; no shared contracts | One feature/module (`~3–10` files); local interfaces | Multi-module, shared API/schema, or cross-repo contract | System-wide architecture, irreversible migration, or critical-path rewrite |
| **Ambiguity** | Exact spec and obvious implementation | Clear goal; minor local choices | Multiple competing designs or underspecified requirements | Open-ended strategic tradeoffs with no clear precedent |
| **Coupling & risk** | Pure, isolated, easily reversible | Standard stateful UI or CRUD logic | Concurrency, auth/security, payments/data integrity, subtle lifecycle timing | Security-critical, distributed state, data-loss risk, or subtle intermittent bug |
| **Verifiability** | Fast deterministic unit test / typecheck proves correctness | Targeted tests + straightforward manual/CLI check | Partial test coverage; requires runtime proof, integration checks, or judgment | Hard to reproduce, flaky, or no automated oracle can settle correctness |

## Decision Rules

1. **Highest signal wins (with a sanity check).** If *any* signal lands in `high` (for example, auth/concurrency risk on a 5-line diff), the task is at least `high`—never average a `high` risk down to `medium` just because the diff is small.
2. **Mechanical scale does not equal high complexity.** A wide, repetitive change with strong compiler/test feedback (like renaming an identifier across 40 TypeScript files) stays `low` or `medium` as long as ambiguity and risk are low.
3. **Escalate `+1` tier on failure.** If a previous attempt failed, produced a flaky result, or uncovered unexpected coupling, bump the complexity by one tier (up to `xhigh`).
4. **Classify per stage when stages differ.** A multi-stage task can have a `low` `recon` stage, a `high` `debug` stage, and a `medium` `implement` stage—don't inflate cheap stages because one stage is hard.

## Examples

- *"Fix a typo in the README and update a broken link."*
  → `low` (local scope, zero ambiguity, zero risk, trivial verification)
- *"Rename `userId` to `accountId` across 35 TypeScript files with strict typechecking."*
  → `medium` (wide scope, but zero ambiguity, low risk, compiler verifies every caller)
- *"Fix a race condition in the 5-line auth token refresh middleware."*
  → `high` (small scope, but high concurrency + security risk and tricky verification)
- *"Standard builder failed twice on a flaky Playwright checkout test involving async webhook retries."*
  → `xhigh` (hard-to-repro async timing + prior failure escalation)

## Output Format

```yaml
complexity: low | medium | high | xhigh
drivers: [<1–2 signals that determined the tier, e.g. coupling_and_risk, ambiguity>]
rationale: <1 concise sentence explaining why this tier and not one lower>
```
