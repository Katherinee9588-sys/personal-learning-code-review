# Mode × Scope × Domain routing

Use this file as the dispatcher. It chooses the smallest useful route; it is not a reason to load every reference.

## 1. Mode

| Mode | Outcome | Interaction rule |
|---|---|---|
| `Learning` | independent mental model and teach-back | complete one module, ask exactly two questions, then wait for the learner's attempt |
| `Assisted` | efficient review with explanations | use checkpoints selectively; continue unless a material ambiguity blocks the review |
| `Delivery` | handoff-ready findings | defect-first; include evidence and limitations, with no forced teaching loop |

If the user says “帮我看懂/学会/准备答辩”, choose `Learning`. If they ask for review findings, choose `Assisted`. If they ask for a report or sign-off, choose `Delivery`.

## 2. Scope

Choose one primary scope and record secondary scopes:

| Scope | Ask first | Primary output |
|---|---|---|
| change/review | what changed and what must remain invariant? | before/after chain and findings |
| system understanding | what real user/system path must be reconstructed? | architecture, ownership, unknowns |
| algorithm implementation | what mathematical claim should the code realise? | notation → equation → code → evidence |
| experiment/evaluation | what is measured, compared, and controlled? | protocol, metrics, validity limits |
| reconstruction | can the learner rebuild the behavior without copying? | independent explanation and small exercise |
| viva/defence | what claims must be explainable under questioning? | evidence-backed answer map |

Do not turn an explicitly narrow change review into a whole-project audit. State out-of-scope areas before reading deeply.

## 3. Domain

Load only the reference matching the evidence:

| Domain signal | Load | Required evidence emphasis |
|---|---|---|
| React/TS, API, UI | `frontend-react-typescript.md` | props/events, state owner, envelope, UI states |
| unfamiliar repository/system | `system-understanding.md` | boundaries, entrypoints, ownership, confidence |
| algorithm, formula, paper code | `algorithm-math-implementation.md` | assumptions, symbols, numerical example, code mapping |
| ROS 2, SLAM, navigation | `robotics-ros2.md` | topics, TF, time, odom, LiDAR, PF/AMCL/Nav2, experiment evidence |
| Python service/backend | `python-backend.md` | runtime path, contracts, errors, persistence, concurrency |
| “I want to rebuild it myself” | `autonomous-reconstruction.md` | blank-page reconstruction, prediction, implementation exercise |
| viva/defence | `viva.md` | claim/evidence/limitation, challenge questions |
| progressive learning | `checkpoints.md` | two questions per module and stop rule |

`C/OS`, `cybersecurity`, and `quant` are lightweight follow-up routes. Use the general causal/evidence chain and name the specialist gap; do not imply complete coverage.

## 4. Routing record

Write this compact record before the first deep explanation:

```text
Mode: Learning | Assisted | Delivery
Primary scope: ...
Secondary scope: ...
Domain references loaded: ...
In scope: ...
Out of scope: ...
Evidence available: static | contract | deterministic | runtime | remote
First real path: ...
```

## 5. Historical claims

“Why the authors/team chose this” is historical evidence, not a gap to fill with a plausible story. Use these labels:

- `观察到`: directly shown by code, issue, commit, experiment, or stated design;
- `合理推断`: consistent with evidence but not proven;
- `未知`: no evidence; ask or leave open.

Never convert `合理推断` or `未知` into a factual origin story.
