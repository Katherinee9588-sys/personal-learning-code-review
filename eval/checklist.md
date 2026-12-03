# V2 reproducible checklist

This checklist verifies the skill package's structure and instruction contracts. It does not evaluate a model's answer quality or any user's project.

## Package integrity

- [ ] `SKILL.md` keeps the original skill name and the three modes.
- [ ] MIT `LICENSE` remains present.
- [ ] every reference linked by the entrypoint exists.
- [ ] YAML metadata parses.

## Routing and teaching contract

- [ ] routing covers `Mode × Scope × Domain`.
- [ ] React/TypeScript compatibility remains explicit.
- [ ] Learning asks exactly two questions per completed module and waits.
- [ ] serious correctness/safety/security/data-loss/viva risks interrupt normally.
- [ ] historical reasons are not invented.

## Domain coverage

- [ ] system reconstruction and unknowns are evidence-labelled.
- [ ] decision chain contains all nine fields.
- [ ] algorithm route maps math to code and a numerical example.
- [ ] robotics route covers topic, TF, time, odometry, LiDAR, PF/AMCL, Nav2, and experiment performance.
- [ ] Python/backend route covers runtime and contract boundaries.
- [ ] autonomous reconstruction and viva routes are present.
- [ ] C/OS, cybersecurity, and quant are explicitly scoped as follow-up/lightweight.

## Fixture coverage

- [ ] React compatibility fixture preserves owner state and callbacks.
- [ ] robotics fixture identifies a topic/TF/time uncertainty.
- [ ] reconstruction fixture distinguishes observed from inferred behavior.
- [ ] checkpoint fixture has two questions and a stop condition.
