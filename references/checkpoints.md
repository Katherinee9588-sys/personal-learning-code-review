# Progressive checkpoints

## Learning mode rule

Divide work into named modules such as `Scope`, `System map`, `Algorithm`, `ROS 2 path`, `Experiment`, or `Viva`. After each module:

1. summarise the model in a compact form;
2. ask exactly two transfer questions;
3. withhold answers and stop;
4. continue only after the learner attempts both, or explicitly asks for the answers.

Do not use two questions as two-part hints for the same fact. Prefer one prediction question and one evidence/transfer question.

## Question templates

1. **Prediction:** “If `<input/event>` changes, which owner updates first, and what output should change?”
2. **Evidence:** “What source, fixture, runtime observation, or metric would prove that explanation rather than its closest alternative?”

For algorithms, replace the first with a small numerical substitution. For ROS 2, ask for the topic/TF/time edge. For viva, ask for a claim plus limitation.

## Feedback after an attempt

Classify each answer as `correct`, `partially correct`, or `blocked`. Explain the smallest correction, point back to evidence, and give one tiny follow-up exercise. Do not silently rewrite the learner's answer into a polished answer.

## Serious-risk interrupt

Pause the normal module sequence immediately for a P0/P1 correctness, safety, security, data-loss, or viva-blocking risk. State the evidence, impact, confidence, and immediate containment/check. Then return to the checkpoint rule only when the learner knows what must not be assumed.

## Assisted and Delivery

`Assisted` may collapse checkpoints when the user wants speed. `Delivery` does not wait for learner attempts, but must preserve evidence status and unknowns.
