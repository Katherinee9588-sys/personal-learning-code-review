id: react-compatibility
mode: Assisted
scope: change/review
domain: react-typescript
path: user clicks archive → Card.onArchive(id) → page owner mutation → refetch → list render
source_of_truth: page-owned server list
must_preserve:
  - request wrapper and response envelope
  - parent callback direction
  - loading/empty/error states
  - identifier semantics
evidence_status: static fixture; no real backend
expected_route: frontend-react-typescript.md
