#!/bin/bash

# GitHub Pages 部署脚本
# 使用方法: GITHUB_TOKEN=xxx ./deploy.sh "commit消息"
# 或者: echo "token" | ./deploy.sh "commit消息"

set -e

REPO_NAME="pdf-viewer"
GITHUB_USER="jhli07"

# 从环境变量或 stdin 获取 token
if [ -z "$GITHUB_TOKEN" ]; then
    echo "请输入 GitHub Token: "
    read -s GITHUB_TOKEN
fi

# 检查参数
if [ -z "$1" ]; then
    COMMIT_MSG="Update PDF viewer"
else
    COMMIT_MSG="$1"
fi

echo "🚀 开始部署到 GitHub Pages..."

# 初始化 git（如果是新仓库）
if [ ! -d .git ]; then
    echo "📦 初始化新仓库..."
    git init
    git checkout -b main
fi

# 添加文件
echo "📝 添加文件..."
git add .

# 提交
echo "💾 提交更改..."
git commit -m "$COMMIT_MSG"

# 添加远程仓库
if ! git remote get-url origin &>/dev/null; then
    echo "🔗 添加远程仓库..."
    git remote add origin "https://${GITHUB_USER}:${GITHUB_TOKEN}@github.com/${GITHUB_USER}/${REPO_NAME}.git"
fi

# 推送到 GitHub
echo "🚀 推送到 GitHub..."
git push -u origin main --force

echo "✅ 部署完成！"
echo "📖 访问地址: https://${GITHUB_USER}.github.io/${REPO_NAME}/"
