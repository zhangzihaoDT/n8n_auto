#!/bin/bash

# n8n 快速启动 - 一行命令版本
# 适用于 macOS / Linux
# 跳过初始设置，直接使用预设的用户名密码

echo "⚡ n8n 快速启动 (一行命令版本)"
echo "👤 用户名: zihao"
echo "🔑 密码: 12345678"
echo "📁 数据目录: ~/.n8n"
echo "📱 访问地址: http://localhost:5678"
echo "⏹️  停止服务: 按 Ctrl+C"
echo ""

# 设置环境变量
export N8N_BASIC_AUTH_ACTIVE=true
export N8N_BASIC_AUTH_USER=admin
export N8N_BASIC_AUTH_PASSWORD=admin123
export N8N_USER_FOLDER=~/.n8n
export N8N_USER_MANAGEMENT_DISABLED=true

# 启动 n8n
npx n8n