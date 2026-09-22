---
name: personal-learning-code-review
description: "A learning-first code review workflow that traces scope, behavior, data flow, and risks before teaching implementation details. Use for React/TypeScript reviews, unfamiliar repositories, API-contract checks, or when the user wants to understand code rather than receive a verdict."
---

# Personal Learning Code Review

Use this skill when the user wants to learn from a code change, understand an unfamiliar frontend, or review a functional/data-flow change. The goal is both a trustworthy review and a stronger mental model for the learner.

## Core behavior

- Start with the requested mode: `Learning`, `Assisted`, or `Delivery`. If the user did not choose, use `Learning` for explanation/understanding requests and `Assisted` for ordinary review requests.
- Do not begin with line-by-line syntax. First establish the change scope and one real user-to-system path.
- Every explanation must locate the code in the functional chain and state its input, output, source of truth, and upstream/downstream dependencies.
- Separate evidence from inference. Label conclusions as `已验证`, `待验证`, `缺失`, or `Mock 暂代`.
- Preserve missingness. Do not invent API fields, permissions, associations, backend behavior, or business rules. Expose the gap and its consequence.
- Prefer code paths, types, request/response shapes, tests, and rendered behavior over comments, screenshots, or names.
- Review the change in context, but report only actionable risks introduced by or materially exposed by the change. Do not rewrite code unless the user asks for implementation.

## Main route

Run this route in order, compressing only when evidence makes a stage irrelevant:

`Scope → Intent → Functional Chain → Data Flow → Code Role Mapping → Before/After → Risk Hypothesis → Implementation Review → AI Challenge → Gap Analysis → Pattern Extraction → Checkpoint`

Read [workflow.md](references/workflow.md) for the stage questions, mode behavior, stopping rule, and output shape.

## High-frequency route: React/TypeScript frontend

For frontend changes, explicitly inspect:

- component/page ownership and the real user action;
- `props` and event direction, especially child-to-parent callbacks;
- request wrapper, URL prefix/proxy, backend envelope, normalization, and response type;
- state ownership, source of truth, derived state, `useEffect` dependencies, loading/error/empty/success states;
- list/detail/edit/delete consistency, identifiers versus display objects, and Mock/API divergence;
- regression surface: pagination, filters, routing, refresh, permissions, optimistic updates, and stale state.

Read [frontend-react-typescript.md](references/frontend-react-typescript.md) when the change touches a React/TypeScript UI or API boundary.

## Learning artifacts

At the end of a `Learning` or `Assisted` review, produce only the artifacts that are useful for the session:

- a compact mental model;
- one or more checkpoint questions, with answers withheld until the learner attempts them unless they ask for the answer;
- a knowledge-log entry for a durable concept or gap;
- a pattern-library entry when a reusable design pattern was identified.

Use the templates in [templates.md](references/templates.md). Do not create a separate log file unless the user asks for a saved artifact.

## Evidence and delivery boundary

Never claim that a real backend, rendered UI, test suite, commit, or push was verified unless it was actually checked. Distinguish local-only, Mock-only, statically inferred, runtime-verified, and remotely verified evidence. Read [evidence-and-verification.md](references/evidence-and-verification.md) for the evidence vocabulary and proportional checks.

For a `Delivery` review, lead with P0/P1/P2 findings and file/line evidence, then include a short learning appendix. For a `Learning` review, lead with the chain and teach-back checkpoints, then list risks. For `Assisted`, interleave concise explanations with findings.

## Source note

This skill is an original synthesis of the user's workflow and public structural ideas from repository-exploration, AI-Agents-public/software-code-review, Claude-Socratic, JeremyMorgan/code-review-skills, and the OpenAI Codex review-agent example. See [source-attribution.md](references/source-attribution.md); do not copy their text or imply endorsement.
