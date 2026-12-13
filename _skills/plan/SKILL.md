---
name: plan
description: Research the codebase, ask clarifying questions, stress-test edge cases, and save a step-by-step implementation plan to plans/ before writing application code. Use when starting a multi-file feature, refactor, or ambiguous task.
metadata:
  role: workflow
  mode: write
---

# Plan Workflow

Follow this workflow before making sweeping code edits. Treat planning as a reviewable artifact phase prior to implementation.

For multi-milestone or project-scale planning, also read [references/projects.md](references/projects.md).

## 1. Research First
- Search and read relevant files in the codebase to understand existing patterns, data models, routes, and conventions.
- Identify existing utilities or components to reuse rather than inventing parallel patterns.

## 2. Ask Clarifying Questions
- Before drafting the final plan, ask short, high-impact questions on any ambiguities (scope, UX/API behavior, edge cases, or constraints).
- Keep MVP scope tight and flag nice-to-have items to defer.

## 3. Stress-Test & Sequence the Plan
Once requirements are clear, produce a structured plan covering:
- **Goal & Scope**: What is included now vs. deferred.
- **Architecture & File Touchpoints**: Exact file paths, symbols/functions, and optional Mermaid diagram for data/control flow.
- **Risks, Edge Cases & Rollback**: Potential failure modes, unintended consequences, and how to roll back safely.
- **Phased TODO Checklist**: Ordered tasks with explicit dependencies, parallelizable tracks, and test/verification steps (unit, integration, or manual checks).

## 4. Persist & Wait for Approval
- Save or update the plan as a Markdown file under `plans/` (e.g., `plans/<feature-slug>.md`).
- Do not start full implementation until the user approves the plan (or explicitly asks to execute a specific task).
