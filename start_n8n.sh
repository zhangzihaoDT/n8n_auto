#!/bin/bash

# n8n 启动脚本 - macOS 优化版
# 使用方法: ./start_n8n.sh

echo "🚀 启动 n8n 自动化工作流平台 (macOS 优化版)..."
echo "📍 项目目录: $(pwd)"
echo ""

# 检查 Node.js 是否安装
if ! command -v node &> /dev/null; then
    echo "❌ 错误: 未找到 Node.js，请先安装 Node.js"
    exit 1
fi

# 检查 npm 是否安装
if ! command -v npm &> /dev/null; then
    echo "❌ 错误: 未找到 npm，请先安装 npm"
    exit 1
fi

# 检查 n8n 是否已安装
if [ ! -d "node_modules/n8n" ]; then
    echo "📦 n8n 未安装，正在安装..."
    npm install n8n
    if [ $? -ne 0 ]; then
        echo "❌ n8n 安装失败"
        exit 1
    fi
    echo "✅ n8n 安装完成"
fi

echo "🔧 启动 n8n (跳过初始设置)..."
echo "👤 用户名: zihao"
echo "🔑 密码: 12345678"
echo "📁 数据目录: ~/.n8n"
echo "📱 访问地址: http://localhost:5678"
echo "⏹️  停止服务: 按 Ctrl+C"
echo ""

# 使用环境变量启动 n8n，跳过初始设置
N8N_BASIC_AUTH_ACTIVE=true \
N8N_BASIC_AUTH_USER=zihao \
N8N_BASIC_AUTH_PASSWORD=12345678 \
N8N_DATA_FOLDER=$HOME/.n8n \
npx n8n