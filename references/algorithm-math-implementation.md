# Algorithm, mathematics, and implementation mapping

Use this route when a learner can read code but cannot connect the formula, algorithm, and observed behavior.

## Mapping sequence

1. **Problem and output:** define the input, desired output, and success criterion.
2. **Assumptions:** state coordinate frame, distribution, independence, differentiability, bounds, or approximation assumptions only when evidenced.
3. **Notation:** define every symbol and its shape/unit.
4. **Equation or recurrence:** show the smallest load-bearing expression.
5. **Micro-example:** substitute concrete small numbers and calculate one step.
6. **Code mapping:** map symbol → variable → function/line → mutation or return value.
7. **Invariant:** state what must remain true after one step or iteration.
8. **Numerical behavior:** check units, dtype, overflow/underflow, normalization, division by zero, indexing, and convergence/termination.
9. **Evidence:** connect the implementation to a test, fixture, trace, metric, or runtime output.
10. **Limitations:** distinguish algorithmic limitation, implementation gap, and untested condition.

## Worked-example discipline

A formula without a worked number is not enough for a learning explanation. Use a tiny example, such as a two-element weighted sum or one Bayes update, and show intermediate values. If the code uses a library call, explain what mathematical operation the call is expected to perform and what evidence confirms it.

## Do not overclaim

- A function named `kalman_update`, `amcl`, or `loss` does not prove the implementation matches the named algorithm.
- A passing unit test with a hand-made fixture does not prove numerical correctness over the operating range.
- A paper citation does not prove the project reproduces the paper's assumptions or evaluation protocol.

Label the mapping `静态映射` until code and runtime evidence support more.

## Algorithm decision chain

For algorithm choices, combine this route with `engineering-decision-chain.md`: the equation explains what the method computes; the decision chain explains why this method was suitable under the observed constraints.
