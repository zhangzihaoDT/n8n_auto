#!/bin/bash

echo "🚀 使用 curl 测试飞书机器人 webhook..."
echo "📍 Webhook URL: https://open.feishu.cn/open-apis/bot/v2/hook/187810d0-8ee8-4ac6-9f17-e48ca6eed509"
echo ""

# 获取当前时间
current_time=$(date "+%Y-%m-%d %H:%M:%S")

echo "📤 发送测试消息..."

# 发送文本消息
curl -X POST \
  "https://open.feishu.cn/open-apis/bot/v2/hook/187810d0-8ee8-4ac6-9f17-e48ca6eed509" \
  -H "Content-Type: application/json" \
  -d "{
    \"msg_type\": \"text\",
    \"content\": {
      \"text\": \"🤖 飞书机器人测试消息\\n⏰ 发送时间: $current_time\\n✅ 如果收到此消息，说明 webhook 配置正确！\"
    }
  }"

echo ""
echo "✅ 测试完成！请检查飞书群组是否收到消息。"