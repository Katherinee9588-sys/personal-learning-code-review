# Evidence and verification

## Evidence ladder

Use the strongest available evidence and state its boundary:

1. static path: source, types, imports, call sites;
2. contract evidence: API docs, schema, fixture, or captured response;
3. deterministic checks: typecheck, lint, unit/integration test;
4. runtime behavior: populated page, interaction, network response, error path;
5. remote delivery: commit, push, CI, or deployed environment.

Higher evidence does not erase lower-level uncertainty. A passing typecheck does not prove the endpoint exists; a screenshot does not prove a real backend; a Mock test does not prove production closure.

## Verification wording

- `已验证`: directly observed or reproduced in the named environment.
- `待验证`: plausible from code, but the confirming evidence was not available.
- `缺失`: an expected link, field, owner, permission, test, or state is absent.
- `Mock 暂代`: behavior is demonstrated only by a mock/fixture/local adapter.

Always include the environment and path when it matters: route, command, fixture, endpoint, or commit. If a check failed because the runner, port, dependency, permission, or network was unavailable, report that as an environment limitation rather than a business defect.

## Read-only default

Review mode does not authorize edits, commits, pushes, messages, or external mutations. If the user asks for implementation after the review, switch tasks explicitly and re-check scope. When code is changed, re-run the smallest relevant verification and update the before/after chain.

## Stop conditions

Stop expanding the review when:

- the intended chain and ownership are clear;
- material assumptions are named;
- each high-risk hypothesis has evidence or a concrete next check;
- findings are actionable and non-duplicative;
- remaining uncertainty would not change the verdict or learning checkpoint.
