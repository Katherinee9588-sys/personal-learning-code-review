# Viva and defence route

Use this route to turn implementation knowledge into honest, concise answers under questioning.

## Answer shape

Answer in four moves:

1. **Claim:** what the system does or why the decision was made.
2. **Mechanism:** the code/data/algorithm path that makes it happen.
3. **Evidence:** the exact test, trace, metric, fixture, or source path.
4. **Limit:** what was not tested, what could fail, or what remains unknown.

If the historical reason is not recorded, say so and give the implementation-based inference separately.

## Question families

Prepare one question per family relevant to the project:

- purpose and scope: what problem did this solve, and what did you exclude?
- mechanism: walk through one input to one output;
- decision: what alternatives and trade-offs mattered?
- correctness: what invariant or formula should hold?
- failure: what happens on missing, delayed, malformed, or contradictory input?
- evaluation: what was measured, compared, repeated, and not controlled?
- limitations: what claim does the evidence not support?
- extension: what would you change first and why?

## Defence card

```markdown
Project claim: ...
One real path: ...
Key decision chain: ...
Strongest evidence: ...
Known limitation: ...
If challenged, I would check: ...
```

Do not memorise a polished answer that exceeds the evidence. A defensible “I did not verify that; here is the next check” is stronger than an invented detail.
