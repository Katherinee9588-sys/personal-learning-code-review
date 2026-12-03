---
name: personal-learning-code-review
description: "A learning-first code review workflow that traces scope, behavior, data flow, and risks before teaching implementation details. Use for React/TypeScript reviews, unfamiliar repositories, API-contract checks, or when the user wants to understand code rather than receive a verdict."
---

# Personal Learning Code Review

Use this skill when the user wants to learn from a code change, reconstruct an unfamiliar system, or review a functional/data-flow change. The goal is both a trustworthy review and a stronger mental model for the learner.

## Core behavior

- Start with the requested mode: `Learning`, `Assisted`, or `Delivery`. If the user did not choose, use `Learning` for explanation/understanding requests and `Assisted` for ordinary review requests.
- Route by three axes before deep reading: `Mode × Scope × Domain`. Keep the original React/TypeScript route as the default compatibility path; add only the domain references that the evidence requires.
- Do not begin with line-by-line syntax. First establish the change scope and one real user-to-system path.
- Every explanation must locate the code in the functional chain and state its input, output, source of truth, and upstream/downstream dependencies.
- Explain system behavior as a causal chain: `Problem → Root Cause → Constraints → Alternatives → Trade-offs → Decision → Implementation → Evidence → Limitations`. Mark historical claims as unknown unless source evidence supports them.
- Separate evidence from inference. Label conclusions as `已验证`, `待验证`, `缺失`, or `Mock 暂代`.
- Preserve missingness. Do not invent API fields, permissions, associations, backend behavior, or business rules. Expose the gap and its consequence.
- Prefer code paths, types, request/response shapes, tests, and rendered behavior over comments, screenshots, or names.
- Review the change in context, but report only actionable risks introduced by or materially exposed by the change. Do not rewrite code unless the user asks for implementation.

## Main route

Run this route in order, compressing only when evidence makes a stage irrelevant:

`Scope → Intent → Functional Chain → Data Flow → Code Role Mapping → Before/After → Risk Hypothesis → Implementation Review → AI Challenge → Gap Analysis → Pattern Extraction → Checkpoint`

Read [workflow.md](references/workflow.md) for the stage questions, mode behavior, stopping rule, and output shape. Read [routing.md](references/routing.md) first when scope or domain is broader than a React/TypeScript change.

## High-frequency route: React/TypeScript frontend

For frontend changes, explicitly inspect:

- component/page ownership and the real user action;
- `props` and event direction, especially child-to-parent callbacks;
- request wrapper, URL prefix/proxy, backend envelope, normalization, and response type;
- state ownership, source of truth, derived state, `useEffect` dependencies, loading/error/empty/success states;
- list/detail/edit/delete consistency, identifiers versus display objects, and Mock/API divergence;
- regression surface: pagination, filters, routing, refresh, permissions, optimistic updates, and stale state.

Read [frontend-react-typescript.md](references/frontend-react-typescript.md) when the change touches a React/TypeScript UI or API boundary.

## Domain routes

Load references on demand, not as a mandatory bundle:

- system architecture or an unfamiliar repository: `system-understanding.md`, `autonomous-reconstruction.md`;
- algorithm or research implementation: `algorithm-math-implementation.md`;
- ROS 2 / robotics: `robotics-ros2.md`;
- Python services or backend APIs: `python-backend.md`;
- viva, defence, or oral explanation: `viva.md`;
- progressive questioning and teach-back: `checkpoints.md`;
- evidence, fixtures, or reproducibility: `evidence-and-verification.md`, `templates.md`.

C and operating systems, cybersecurity, and quantitative finance are explicit follow-up/lightweight routes in `routing.md`; do not imply that this skill provides a full specialist curriculum for them.

## Learning artifacts

At the end of a `Learning` or `Assisted` review, produce only the artifacts that are useful for the session:

- a compact mental model;
- one or more checkpoint questions, with answers withheld until the learner attempts them unless they ask for the answer;
- a knowledge-log entry for a durable concept or gap;
- a pattern-library entry when a reusable design pattern was identified.

Use the templates in [templates.md](references/templates.md). Do not create a separate log file unless the user asks for a saved artifact.

In `Learning` mode, divide the review into modules. Ask exactly two checkpoint questions after each completed module, then stop and wait for the learner's attempt. Surface a serious correctness, safety, data-loss, security, or viva-blocking risk immediately with evidence and a next action; do not wait for the checkpoint boundary to mention it.

## Evidence and delivery boundary

Never claim that a real backend, rendered UI, test suite, commit, or push was verified unless it was actually checked. Distinguish local-only, Mock-only, statically inferred, runtime-verified, and remotely verified evidence. Read [evidence-and-verification.md](references/evidence-and-verification.md) for the evidence vocabulary and proportional checks.

For a `Delivery` review, lead with P0/P1/P2 findings and file/line evidence, then include a short learning appendix. For a `Learning` review, lead with the chain and teach-back checkpoints, then list risks. For `Assisted`, interleave concise explanations with findings. For system reconstruction, include a confidence-labelled architecture map and an explicit unknowns register.

## Source note

This skill is an original synthesis of the user's workflow and public structural ideas from repository-exploration, AI-Agents-public/software-code-review, Claude-Socratic, JeremyMorgan/code-review-skills, and the OpenAI Codex review-agent example. See [source-attribution.md](references/source-attribution.md); do not copy their text or imply endorsement.
