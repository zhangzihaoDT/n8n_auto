#!/bin/bash

echo "🚀 启动 n8n (静默模式)..."
echo "📍 访问地址: http://localhost:5678"
echo ""
echo "📝 首次访问需要设置管理员账户 (Set up owner account):"
echo "   📧 Email: admin@example.com"
echo "   👤 First Name: Admin"
echo "   👤 Last Name: User"
echo "   🔒 Password: Admin123456"
echo ""
echo "⚠️  请确保填写所有必填字段 (marked with *)"
echo "✅ 设置完成后即可开始使用 n8n"
echo ""

# 启动 n8n (隐藏弃用警告)
NODE_NO_WARNINGS=1 npx n8n