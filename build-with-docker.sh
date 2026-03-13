#!/bin/bash

# ==========================================
# Docker 编译脚本 - Awesome OpenClaw Tutorial
# ==========================================

# 设置变量
IMAGE="jekyll/jekyll:4.2.2"
SITE_DIR="_site"

echo "========================================="
echo "开始通过 Docker 编译 Jekyll 静态网站..."
echo "========================================="

# 1. 清理旧产物
if [ -d "$SITE_DIR" ]; then
    echo "🧹 清理旧的 $SITE_DIR 目录..."
    rm -rf "$SITE_DIR"
fi

# 2. 检查 Docker 是否运行
if ! docker info > /dev/null 2>&1; then
    echo "❌ 错误: Docker 未运行，请先启动 Docker。"
    exit 1
fi

# 3. 运行 Docker 编译
# 映射当前目录到 /srv/jekyll
# 自动安装依赖并执行 build
echo "🚀 启动 Docker 容器进行编译..."
docker run --rm \
  --volume="$PWD:/srv/jekyll" \
  --env JEKYLL_ENV=production \
  $IMAGE \
  bash -c "bundle install && jekyll build"

# 4. 检查结果
if [ -d "$SITE_DIR" ]; then
    echo ""
    echo "========================================="
    echo "✅ 编译成功!"
    echo "静态文件目录: $(pwd)/$SITE_DIR"
    echo "你可以直接将 $SITE_DIR 目录下的内容上传到服务器。"
    echo "========================================="
else
    echo ""
    echo "❌ 错误: 编译失败，未生成 $SITE_DIR 目录。"
    exit 1
fi
