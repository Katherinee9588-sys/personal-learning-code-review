# Autonomous reconstruction

Use this route when the learner wants to be able to implement or review without handing the entire task to AI.

## Two-pass method

### Pass A — predict before reading details

Write a one-page hypothesis: user/system goal, inputs, outputs, likely owner, one happy path, two failure paths, and the strongest unknown. Do not fill gaps with familiar framework defaults.

### Pass B — prove or revise

Read only the entrypoint, contract, owner, and verifier first. Mark each hypothesis as confirmed, revised, or unknown. Then trace one path end to end before opening helpers. Keep a question log: “what evidence would distinguish these two explanations?”

## Rebuild exercise

After the explanation, close the source and implement a minimal version with the same observable contract. The exercise should include one happy path, one failure path, one invariant, and one test/fixture. Compare behavior, not text similarity.

## AI boundary

AI may provide navigation hints, explain syntax, or challenge a hypothesis. The learner should still state the scope, source of truth, invariants, and expected evidence before accepting generated code. If the learner cannot predict a state transition, the module is not complete.

## Completion evidence

Count a module as reconstructed only when the learner can:

- name the entrypoint and owner;
- predict an input/output transition;
- explain one trade-off and one limitation;
- identify the next file or runtime check without being given the path;
- rebuild a small slice or write a focused test.
