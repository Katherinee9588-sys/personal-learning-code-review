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
2. Which response field is the source of truth for <UI value>?
3. What evidence would prove this is real-backend closure rather than Mock closure?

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
