#!/usr/bin/env python3
"""
飞书自定义机器人 Webhook 测试脚本
"""

import requests
import json
from datetime import datetime

def test_feishu_webhook():
    """测试飞书机器人 webhook"""
    
    # 飞书机器人 webhook URL
    webhook_url = "https://open.feishu.cn/open-apis/bot/v2/hook/187810d0-8ee8-4ac6-9f17-e48ca6eed509"
    
    # 准备消息内容
    current_time = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    
    # 测试不同类型的消息
    test_messages = [
        {
            "name": "文本消息",
            "payload": {
                "msg_type": "text",
                "content": {
                    "text": f"🤖 飞书机器人测试消息\n⏰ 发送时间: {current_time}\n✅ 如果收到此消息，说明 webhook 配置正确！"
                }
            }
        },
        {
            "name": "富文本消息",
            "payload": {
                "msg_type": "post",
                "content": {
                    "post": {
                        "zh_cn": {
                            "title": "🚀 n8n 自动化测试",
                            "content": [
                                [
                                    {
                                        "tag": "text",
                                        "text": "这是一条来自 n8n 自动化项目的测试消息"
                                    }
                                ],
                                [
                                    {
                                        "tag": "text",
                                        "text": "测试时间: "
                                    },
                                    {
                                        "tag": "text",
                                        "text": current_time,
                                        "style": ["bold"]
                                    }
                                ],
                                [
                                    {
                                        "tag": "text",
                                        "text": "状态: "
                                    },
                                    {
                                        "tag": "text",
                                        "text": "✅ 连接成功",
                                        "style": ["bold"]
                                    }
                                ]
                            ]
                        }
                    }
                }
            }
        }
    ]
    
    headers = {
        "Content-Type": "application/json"
    }
    
    print("🚀 开始测试飞书机器人 webhook...")
    print(f"📍 Webhook URL: {webhook_url}")
    print("-" * 50)
    
    for i, message in enumerate(test_messages, 1):
        print(f"\n📤 测试 {i}: {message['name']}")
        
        try:
            response = requests.post(
                webhook_url,
                headers=headers,
                data=json.dumps(message['payload']),
                timeout=10
            )
            
            print(f"   状态码: {response.status_code}")
            print(f"   响应: {response.text}")
            
            if response.status_code == 200:
                response_data = response.json()
                if response_data.get('code') == 0:
                    print(f"   ✅ {message['name']} 发送成功！")
                else:
                    print(f"   ❌ {message['name']} 发送失败: {response_data.get('msg', '未知错误')}")
            else:
                print(f"   ❌ HTTP 请求失败: {response.status_code}")
                
        except requests.exceptions.RequestException as e:
            print(f"   ❌ 网络请求异常: {e}")
        except json.JSONDecodeError as e:
            print(f"   ❌ JSON 解析错误: {e}")
        except Exception as e:
            print(f"   ❌ 未知错误: {e}")
    
    print("\n" + "=" * 50)
    print("🎯 测试完成！请检查飞书群组是否收到消息。")

if __name__ == "__main__":
    test_feishu_webhook()