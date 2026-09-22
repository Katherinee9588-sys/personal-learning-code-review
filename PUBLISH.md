# Publish checklist

本地仓库已经初始化并提交到 `main`。GitHub凭据需要由仓库所有者在自己的环境中完成登录。

## 新建公开仓库并推送

```bash
gh auth login -h github.com
gh repo create personal-learning-code-review --public --source=. --remote=origin --push
```

## 已有同名仓库

```bash
git remote add origin https://github.com/<your-account>/personal-learning-code-review.git
git push -u origin main
```

推送前确认：

```bash
git status --short --branch
git log --oneline -1
```
