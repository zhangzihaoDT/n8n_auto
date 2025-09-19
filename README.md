# n8n 自动化工作流项目

这是一个使用 n8n 创建的自动化工作流项目，帮助您了解和使用 n8n 进行流程自动化。

## 🚀 快速开始

### 方式一：简单启动（推荐）
```bash
./simple_start.sh
```

### 方式二：快速启动（包含认证配置）
```bash
./quick_start.sh
```

### 方式三：完整启动脚本
```bash
./start_n8n.sh
```

### 方式四：直接命令启动
```bash
npx n8n
```

## 📝 初始设置

首次访问 http://localhost:5678 需要设置管理员账户：

**Set up owner account 表单填写：**
- **Email*** : `admin@example.com`
- **First Name*** : `Admin`
- **Last Name*** : `User`  
- **Password*** : `Admin123456`

⚠️ 所有标记 * 的字段都是必填项

✅ 设置完成后即可开始使用 n8n

## 📁 项目结构

```
n8n-automation/
├── README.md              # 项目说明文档
├── package.json           # Node.js 依赖配置
├── simple_start.sh        # 简单启动脚本（推荐）
├── quick_start.sh         # 快速启动脚本（包含认证配置）
├── start_n8n.sh          # 完整启动脚本
├── main.py               # Python 自动化脚本示例
├── pyproject.toml        # Python 项目配置
├── macOS_启动指南.md      # macOS 专用启动指南
├── N8N_指南.md           # n8n 使用指南
└── 示例工作流.md          # n8n 工作流示例
```

## 📚 学习资源

1. **[N8N_指南.md](./N8N_指南.md)** - 完整的 n8n 概念和使用指南
2. **[示例工作流.md](./示例工作流.md)** - 实用的工作流示例和配置
3. **[官方文档](https://docs.n8n.io/)** - n8n 官方文档

## 🛠️ 环境要求

- Node.js 18+
- npm 或 yarn
- Python 3.13+ (可选，用于 UV 包管理)

## 💡 什么是 n8n？

n8n 是一个开源的工作流自动化工具，允许您：
- 🔗 连接不同的服务和应用
- 🎨 通过可视化界面创建工作流
- ⚡ 自动化重复性任务
- 🔄 处理数据转换和集成

## 🎯 使用场景

- **数据同步**: 在不同系统间同步数据
- **通知自动化**: 自动发送告警和报告
- **API 集成**: 连接和协调多个 API
- **内容管理**: 自动化内容发布和管理
- **业务流程**: 自动化业务工作流程

## 🔧 常用命令

```bash
# 安装依赖
npm install

# 启动 n8n
npx n8n

# 使用启动脚本
./start_n8n.sh

# 查看 n8n 版本
npx n8n --version
```

## 📖 快速教程

1. **首次设置**: 访问 http://localhost:5678 创建管理员账户
2. **创建工作流**: 点击"新建工作流"开始
3. **添加节点**: 从左侧面板拖拽节点到画布
4. **连接节点**: 连接节点创建数据流
5. **测试运行**: 点击"执行工作流"测试

## 🤝 贡献

欢迎提交 Issue 和 Pull Request 来改进这个项目！

## 📄 许可证

本项目采用 ISC 许可证。