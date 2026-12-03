# Engineering decision chain

Use this chain whenever the learner asks “why did you do this?”, “what problem does this solve?”, or needs to defend a design.

```text
Problem
→ Root Cause
→ Constraints
→ Alternatives
→ Trade-offs
→ Decision
→ Implementation
→ Evidence
→ Limitations
```

## Required fields

| Field | Question | Evidence rule |
|---|---|---|
| Problem | what failed or was hard to achieve? | observed symptom or explicit requirement |
| Root Cause | which mechanism explains it? | path, measurement, or controlled comparison |
| Constraints | what could not be changed? | project, runtime, safety, time, or interface fact |
| Alternatives | what credible options existed? | name at least one rejected option when relevant |
| Trade-offs | what did each option gain/lose? | do not call a preference a fact |
| Decision | what was chosen and why? | mark history as `观察到`, `合理推断`, or `未知` |
| Implementation | where is the decision encoded? | file/function/config/launch/test evidence |
| Evidence | how do we know it helps? | deterministic check, runtime result, or experiment |
| Limitations | where might it fail? | include untested cases and validity boundary |

## Safe answer form

```markdown
**Claim:** ...
**Chain:** Problem → ... → Decision → ...
**Evidence:** 已验证 / 待验证 / 缺失 / Mock 暂代 — <path or command>
**Not known:** ...
**If challenged:** the smallest honest answer is ...
```

Do not infer the original author's motivation from the final code. If no commit, issue, experiment, or design note records the reason, say “the implementation is observable; the historical reason is unknown.”

## Trade-off prompts

Ask the learner to compare along the dimensions that matter to the system: correctness, latency, memory, robustness, observability, maintainability, safety, reproducibility, and implementation cost. Only use dimensions supported by the domain and evidence.
