# Learning templates

Use these as small reusable records. Adapt the wording to the actual codebase; do not fill unknown facts with placeholders that look confirmed.

## Mental model

```markdown
## Mental model: <feature>

**Purpose:** <one sentence>
**Entry:** <route/component/user action>
**Owner:** <state/request/mutation owner>
**Source of truth:** <server/URL/form/local state, with status>
**Chain:** <action> → <handler> → <request/state> → <response> → <render>
**Invariant:** <what must remain true>
**Known gap:** <missing/unverified/Mock-only fact, or none>
```

## Knowledge log

```markdown
## <concept>

**Status:** Solid | Shaky | Struggling
**Evidence date:** YYYY-MM-DD
**What I can explain:** <learner's own words>
**What still breaks:** <specific confusion or missed edge>
**Next exercise:** <small prediction or code path to trace>
```

## Pattern library

```markdown
## Pattern: <name>

**Trigger:** <when it appears>
**Mechanism:** <why it works>
**Evidence signature:** <what to search for in code/data>
**Safe use:** <boundary or invariant>
**Common trap:** <how it fails>
**Seen in:** <project/file, if relevant>
```

## Checkpoint

```markdown
### Checkpoint
1. If <input/event> changes, which owner updates first and why?
2. What evidence would prove this is real-backend closure rather than Mock closure?

Learner answer: >
Feedback: <only after an attempt, unless the learner asks for the answer>
```

## Finding

```markdown
- [P1] <absolute-or-repo-relative-file>:<line>
  - Observed: <specific code/data evidence>
  - Impact: <broken behavior or regression>
  - Fix direction: <concrete next change, not a full unrequested patch>
  - Status: 已验证 | 待验证 | 缺失 | Mock 暂代
```

## Routing record

```markdown
Mode: Learning | Assisted | Delivery
Primary scope: <...>
Secondary scope: <...>
Domain references loaded: <...>
In scope: <...>
Out of scope: <...>
First real path: <...>
```

## System map

```markdown
## System map: <feature/system>

**Job:** <one sentence>
**Entry:** <route/CLI/node/function>
**Boundaries:** <user | service | sensor | file | database | model>
**Owner/source of truth:** <value and status>
**Observed chain:** <trigger> → <...> → <output>
**Inferred links:** <label each as reasonable inference>
**Unknowns:** <what is missing and why it matters>
```

## Engineering decision

```markdown
## Decision: <choice>

**Problem:** ...
**Root Cause:** ...
**Constraints:** ...
**Alternatives:** ...
**Trade-offs:** ...
**Decision:** ...
**Implementation:** <file/function/config>
**Evidence:** <status + command/path>
**Limitations:** ...
**History status:** 观察到 | 合理推断 | 未知
```

## Algorithm map

```markdown
## Algorithm: <name>

**Input/output:** ...
**Assumptions:** ...
**Symbols/shapes/units:** ...
**Load-bearing equation:** ...
**Micro-example:** ...
**Code mapping:** symbol → variable → function/line
**Invariant:** ...
**Numerical risks:** ...
**Evidence:** 静态映射 | fixture | runtime | experiment
**Limitations:** ...
```

## Robotics edge

```markdown
| Edge | Type/QoS | Frame/time | Owner | Evidence | Status |
|---|---|---|---|---|---|
| sensor → estimator | ... | ... | ... | ... | ... |
```

## Viva card

```markdown
Claim: ...
Mechanism: ...
Evidence: ...
Limitation: ...
Next check if challenged: ...
```

## Reproducibility record

```markdown
Environment: ...
Command/path: ...
Input/fixture/seed: ...
Expected: ...
Observed: ...
Status: passed | failed | blocked | not run
Boundary: ...
```
