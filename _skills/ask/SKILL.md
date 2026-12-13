---
name: ask
description: Read-only investigation, classification, and explanation of code, architecture, history, pre-ship change impact, or task difficulty. Use whenever the user asks how something works, why it was built or changed that way, where code should live, what a change could break ("blast radius"), how complex a task is, what type of problem it is, or wants read-only research without editing code.
metadata:
  role: router
  mode: read-only
---

# Ask

Strictly **read-only** on project code: investigate, classify, and explain without modifying application files (temporary proof scripts for blast-radius checks are fine if cleaned up or run outside the diff).

## Route by Question Type

Read the matching reference file before answering:

| Question Type | Examples | Read |
|---|---|---|
| **Runtime flow & architecture** | "How does X work?", code walkthroughs, placement/ownership/layering ("where should this live?") | [references/how.md](references/how.md) |
| **Motivation & history** | "Why does X work this way?", "Why did we pick Y?", design rationale, regressions, postmortems, thresholds | [references/why.md](references/why.md) |
| **Pre-ship impact & risk** | "Blast radius of X", "What could this break?", sanity-checking a diff you don't trust yet | [references/blast-radius.md](references/blast-radius.md) |
| **Problem type classification** | "What kind of task is this?", breaking a prompt into cognitive stages | [references/problem-type.md](references/problem-type.md) |
| **Complexity classification** | "How complex or risky is this ticket?", sizing difficulty (`low`–`xhigh`) | [references/complexity.md](references/complexity.md) |
| **External / open research** | Comparing libraries, docs synthesis, evaluating external options | [references/research.md](references/research.md) |

- If a question spans two types (for example, how something works *and* why it is shaped that way, or sizing both problem type and complexity), read both references and keep each part clearly separated in the answer.
- If the user asks **which LLM model or effort level** to use for a task, classify `problem-type` + `complexity` first, then consult `orchestrate`'s `references/model-selection.md` so model routing stays in one single source of truth.
