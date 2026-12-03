# Personal Learning Code Review

一个给个人开发者使用的学习型工程审查 Skill：先建立 Scope、功能链路和数据流，再解释系统因果链、判断实现风险，最后用 checkpoint 检查是否真的理解。

它特别适合 React/TypeScript 前端、API contract 对齐、state ownership、父子 props/event、`useEffect`、列表/详情一致性、Mock/API 边界、机器人 ROS 2、算法实现、Python/backend、代码自主重建和答辩准备。

V2 的入口是 `Mode × Scope × Domain` 路由：不会把所有参考资料一次性塞进上下文，而是根据证据加载对应模块。C/OS、security 和 quant 目前是明确标记的后续或轻量专项，不会伪装成完整领域课程。

## 三种模式

- `Learning`：AI是导师兼审查者，先帮助你建立 mental model，再用问题促成 teach-back。
- `Assisted`：AI给出可执行的审查意见，同时解释关键链路。
- `Delivery`：AI优先输出P0/P1/P2发现、文件/行号和验证状态，适合交付审查结果。

## 安装

将 `personal-learning-code-review/` 复制到 Codex 的 skills 目录，或把该目录作为 Agent Skills 兼容工具的 skill 使用。入口是 `SKILL.md`；详细内容按需读取 `references/`。

## 推荐调用

```text
Use $personal-learning-code-review in Learning mode. Review this React/TypeScript change. First map Scope → Intent → Functional Chain → Data Flow, then ask me two checkpoints before giving the final verdict.
```

系统理解/机器人项目示例：

```text
Use $personal-learning-code-review in Learning mode. Reconstruct this robotics system from Problem → Root Cause → Constraints → Alternatives → Trade-offs → Decision → Implementation → Evidence → Limitations. Route the review by scope and domain, load only the relevant references, and ask exactly two checkpoints after each module.
```

## 设计原则

- 不从单行语法开始，先从真实用户动作和上下游关系开始。
- 不把类型声明当成运行时契约，不把Mock闭环当成真实后端闭环。
- 不猜缺失字段、权限、关联关系或业务规则。
- 每个结论标记证据状态：已验证、待验证、缺失、Mock暂代。

## 目录

```text
SKILL.md
agents/openai.yaml
references/
  workflow.md
  routing.md
  system-understanding.md
  autonomous-reconstruction.md
  engineering-decision-chain.md
  algorithm-math-implementation.md
  robotics-ros2.md
  python-backend.md
  viva.md
  checkpoints.md
  frontend-react-typescript.md
  templates.md
  evidence-and-verification.md
  source-attribution.md
eval/
  run-checks.sh
  checklist.md
  fixtures/
```

## 许可

本仓库文件使用MIT License。参考来源和许可说明见[references/source-attribution.md](references/source-attribution.md)。

## V2 验证

在仓库根目录运行：

```bash
bash eval/run-checks.sh
```

这会检查入口引用、必需模块、YAML、MIT 许可、React 兼容性、四类领域夹具和 checkpoint 规则。它是静态/结构性检查，不等同于模型评测、真实后端验证或真实 ROS 运行。

## GitHub兜底推送

当前环境没有可用的GitHub凭据时，在本目录执行：

```bash
gh auth login -h github.com
gh repo create personal-learning-code-review --public --source=. --remote=origin --push
```

如果仓库已在GitHub中存在，则改用：

```bash
git remote add origin https://github.com/<your-account>/personal-learning-code-review.git
git push -u origin main
```
