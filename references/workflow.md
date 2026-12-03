# Review workflow

## 1. Choose the mode

| Mode | Primary outcome | AI posture | Default output |
|---|---|---|---|
| Learning | Build an independent mental model | Tutor and reviewer; ask focused questions before revealing answers | chain, map, checkpoints, gaps, patterns |
| Assisted | Review efficiently while explaining important decisions | Reviewer with short teaching pauses | findings plus concise chain and evidence |
| Delivery | Produce a review artifact suitable for handoff | Defect-first reviewer; do not turn the report into a lesson | P0/P1/P2 findings, verdict, verification gaps |

If mode is unclear, infer it from the user's verb and preserve the option to switch. A user asking “帮我看懂” is Learning; “帮我review” is Assisted; “给我可提交的审查意见” is Delivery.

## 2. Scope

Answer before reading deeply:

- What changed, and what is explicitly out of scope?
- Is this presentation, behavior, data contract, persistence, or multiple layers?
- What evidence is available: diff, issue, design, tests, running page, API docs?
- What must remain unchanged?

Convert vague requests into a boundary table. For example, a Table→Card change may allow JSX/layout and `columns` replacement while preserving requests, filters, pagination, parent state, CRUD callbacks, types, and business rules.

## 3. Intent

State the intended user-visible and system-visible outcome in one sentence. Identify the invariant that should survive the change. If intent is not stated, mark it as an assumption and use the smallest safe interpretation.

## 4. Functional Chain

Trace one concrete path end to end:

`user action → entry component/route → event handler → state transition → request or local operation → backend/mock boundary → response normalization → state update → render/state visible to user → follow-up action`

For a read-only UI change, trace at least the load path and one relevant action path. For create/update/delete, trace success, failure, refresh, and stale-data behavior when evidence exists.

## 5. Data Flow

For each important field, record:

`source → transport/request key → backend response key → normalization → state key → prop/event path → rendered field`

Call out identifier/display-object pairs such as `bound_airport_id` versus `bound_airport`; never silently substitute one for the other. Mark list/detail dual sources and determine whether they share a source of truth.

## 6. Code Role Mapping

Map responsibilities, not just filenames:

| Role | Evidence to locate |
|---|---|
| Entry | route, page, exported component, event origin |
| Owner | state, request orchestration, mutation authority |
| Presenter | layout, mapping, formatting, UI state |
| Contract | request/response types, API wrapper, schema |
| Boundary | proxy/prefix, mock adapter, backend envelope |
| Verifier | tests, assertions, runtime checks, rendered state |

If one module performs several roles, identify the coupling and whether it is relevant to the change.

## 7. Before/After

Describe the old and new path, not only the diff. Confirm what remains invariant. A visual refactor is not complete if it accidentally changes request ownership, field semantics, event direction, or empty/loading/error behavior.

## 8. Risk Hypothesis

Before judging implementation, write 2–5 falsifiable hypotheses. Examples:

- The displayed status may be mapped from a field that the list endpoint does not actually return.
- The child callback may update local presentation state while the page owner remains stale.
- `useEffect` may refetch on an unstable object dependency or miss the identifier dependency.
- Mock data may make a relation look complete even though the real response is missing it.

For each hypothesis, specify the cheapest confirming evidence.

## 9. Implementation Review

Inspect the smallest set of files that can prove or disprove the hypotheses. For each issue include:

1. severity: P0/P1/P2;
2. file and line;
3. observed behavior;
4. why it breaks the intended chain or creates regression risk;
5. a concrete fix direction;
6. confidence and verification status.

Do not report style preferences as defects unless they affect correctness, accessibility, maintainability, or the stated learning goal.

## 10. AI Challenge

Challenge your first interpretation:

- What evidence would make this conclusion wrong?
- Am I confusing a type declaration with a runtime guarantee?
- Am I treating Mock closure as backend closure?
- Is this a new defect, a pre-existing condition, or merely unverified?
- Could the visible behavior come from stale code, a different route, or a different response envelope?

Stop when the remaining questions would not change the verdict, risk, or verification plan.

## 11. Gap Analysis

Classify gaps as `missing`, `unverified`, `Mock-only`, `contract mismatch`, `ownership ambiguity`, or `regression risk`. Explain the impact and the next smallest check. Do not fill a gap with a guessed value.

## 12. Pattern Extraction

Extract at most three reusable patterns. Each pattern needs: trigger, underlying mechanism, evidence signature, safe use, and common trap. Prefer patterns such as “presentation-only refactor preserves owner callbacks” or “normalize API envelopes at the boundary.”

## 13. Checkpoint

Ask questions that test transfer, not memory. Good questions ask the learner to predict a state transition, identify the source of truth, or name the next file/API to inspect. In `Learning`, ask exactly two questions after each module and wait for the learner's attempt before giving the answer unless the user asks for it. `Assisted` may use fewer checkpoints for speed; `Delivery` records the verification gap without waiting.

## Output skeleton

```text
Mode: Learning | Assisted | Delivery
Scope: ...
Intent: ...

Functional chain:
...

Data flow:
...

Code roles:
...

Findings:
- [P1] file:line — ...

Gaps and evidence status:
...

Mental model:
...

Checkpoint:
1. ...
2. ...
```
