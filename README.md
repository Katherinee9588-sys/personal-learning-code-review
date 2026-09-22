# Personal Learning Code Review

一个给个人开发者使用的学习型代码审查 Skill：先建立 Scope、功能链路和数据流，再判断实现风险，最后用 checkpoint 检查是否真的理解。

它特别适合 React/TypeScript 前端、API contract 对齐、state ownership、父子 props/event、`useEffect`、列表/详情一致性，以及 Mock/API 边界审查。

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
  frontend-react-typescript.md
  templates.md
  evidence-and-verification.md
  source-attribution.md
```

## 许可

本仓库文件使用MIT License。参考来源和许可说明见[references/source-attribution.md](references/source-attribution.md)。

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
