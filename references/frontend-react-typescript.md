# React/TypeScript and API-contract review

Use this reference only when the change touches a React/TypeScript frontend or its API boundary.

## Contract path

Trace:

`caller → API wrapper → URL prefix/proxy → backend endpoint → response envelope → API normalization → typed result → state → component props → rendered UI`

The type must be checked against the runtime response. A TypeScript interface is not evidence that the backend sends the field. Verify the actual request, response sample, schema, fixture, or runtime output.

Check:

- URL spelling, version, hyphen/underscore differences, and proxy behavior;
- HTTP method, query/body keys, pagination shape, and error envelope;
- `data`/`meta.pagination` or equivalent envelope normalization;
- list/detail field differences and identifiers versus nested display objects;
- whether optional fields remain optional in loading, empty, and error states;
- mutation response versus explicit refetch, and stale cache behavior.

## State ownership

For each mutable value, identify the owner and mutation authority:

| Question | Evidence |
|---|---|
| Who creates the state? | `useState`, reducer, query hook, context |
| Who can change it? | setter, dispatch, mutation hook, parent callback |
| Who renders it? | JSX read, derived selector, child prop |
| What is the source of truth? | server response, URL, form draft, local state |
| What invalidates it? | mutation success, route change, filter change, timer |

Watch for duplicated state, child-owned copies of parent data, callbacks that update only presentation state, and a detail view that is not refreshed after mutation.

## Events and effects

For a child-to-parent interaction, write the direction explicitly:

`user action → child handler → callback prop → parent handler → owner state/request → parent render → child receives new props`

For every `useEffect`, record:

- trigger dependencies;
- reads from closure;
- side effects performed;
- cleanup/cancellation behavior;
- behavior on first render, identifier change, rapid change, unmount, and failure.

Do not call an effect “correct” because its dependency array silences a linter. Check whether the dependencies describe the actual data contract and lifecycle.

## UI states and regressions

Review the populated path first, then inspect:

- initial/loading;
- success with zero items;
- success with many items/pagination;
- request failure and retry;
- partial/missing fields;
- disabled/pending mutation;
- permission or read-only state;
- route refresh and back/forward behavior.

The visual change must preserve the relevant non-visual behavior. For Table→Card, the safe default is:

`columns + table renderer → list.map(item => Card)`

while preserving request logic, filters, pagination, parent state, callbacks, field semantics, and CRUD behavior unless the scope explicitly changes them.

## Review evidence examples

- `已验证`: the response fixture or live network output contains the field and the rendered value matches it.
- `待验证`: the code assumes an envelope or field but no response evidence was available.
- `缺失`: the UI requires a field or action, but no request, response, state, or owner exists.
- `Mock 暂代`: the local adapter supplies behavior that has not been demonstrated against the real backend.
