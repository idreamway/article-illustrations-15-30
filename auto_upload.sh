#!/bin/bash
# 自动上传脚本 - 当图片下载完成后自动推送到GitHub

WORK_DIR="/home/work/dumate/6d2dfb13fed24be991bfea64357448bf/workspace/ses_1843871c0ffe5GRgF7RxMbq3lc/article-images"
REPO_URL="https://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@github.com/idreamway/article-illustrations-15-30.git"

cd "$WORK_DIR"

# 初始化git（如果未初始化）
if [ ! -d .git ]; then
    git init
    git config user.email "idreamway@users.noreply.github.com"
    git config user.name "idreamway"
fi

# 检查远程仓库
if ! git remote | grep -q origin; then
    git remote add origin "$REPO_URL"
fi

# 获取当前已下载图片数
CURRENT_COUNT=$(find . -name "image-*.png" -type f -size +1k | wc -l)
echo "Current downloaded images: $CURRENT_COUNT"

# 如果已有图片，先提交
if [ $CURRENT_COUNT -gt 0 ]; then
    git add -A
    git commit -m "Add $CURRENT_COUNT images (batch upload)" || true
    
    # 尝试推送
    git branch -M main
    git push -u origin main || echo "Push failed, will retry later"
fi

echo "Upload script completed at $(date)"
