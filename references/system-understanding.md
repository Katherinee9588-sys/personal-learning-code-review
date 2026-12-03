# System understanding

Use this route when the learner needs a coherent whole rather than disconnected file explanations.

## System boundary

Start with one sentence for the system's job and a boundary table:

| Boundary | Evidence to locate | Status |
|---|---|---|
| user/operator | real action, input, expected visible outcome | 已验证 / 待验证 |
| entrypoint | route, CLI, launch file, node, exported function | ... |
| orchestration | page owner, service, controller, pipeline | ... |
| state/data source | server, sensor, bag, file, DB, URL, local state | ... |
| external boundary | API, middleware, ROS graph, hardware, model | ... |
| verifier | test, fixture, metric, log, runtime observation | ... |

Do not call a dependency “the backend” or “the source of truth” from its filename alone.

## Causal reconstruction

For one concrete path, fill:

```text
Trigger → entrypoint → orchestration → transformation → external boundary
        → response/sensor/file → state update → visible/output effect → next action
```

At every arrow record input, output, owner, and evidence. If an arrow is absent, write `缺失` rather than smoothing the chain.

## Architecture map

Separate three kinds of statements:

1. `Observed`: source or runtime directly shows it.
2. `Inferred`: it is the smallest explanation consistent with observed facts.
3. `Unknown`: multiple explanations remain possible.

The final map should include components, data/control edges, failure edges, and the source of truth for each mutable value. A diagram without evidence labels is a hypothesis, not a verified architecture.

## Ownership questions

For each important value ask:

- who creates it?
- who can mutate it?
- who reads it?
- what invalidates it?
- what happens when the producer fails or returns partial data?

This catches duplicated state, stale detail views, hidden global state, and “the model says so” explanations that lack a runtime owner.

## Unknowns register

Use a small register rather than guessing:

| Unknown | Why it matters | Cheapest next evidence | Consequence if false |
|---|---|---|---|
| ... | ... | source/fixture/log/runtime check | ... |

Stop expanding once the user path, ownership, material risks, and next checks are clear.
