#!/bin/bash
# 用法：把 USER 和 REPO 改成你的，然后 bash deploy.sh
USER=${GITHUB_USER:-你的用户名}
REPO=${GITHUB_REPO:-maqian}
set -e
cd "$(dirname "$0")"
git init -q 2>/dev/null || true
git add -A
git commit -q -m "码签原型" 2>/dev/null || echo "没有新改动"
git branch -M main
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$USER/$REPO.git"
echo "接下来会要求输入 GitHub 用户名和 Personal Access Token（不是密码）"
git push -u origin main
echo
echo "推完了。去 https://github.com/$USER/$REPO/settings/pages 选 main 分支、/ (root)，保存。"
echo "一两分钟后访问 https://$USER.github.io/$REPO/"
