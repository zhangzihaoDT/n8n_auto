# macOS n8n 快速启动指南

## 🍎 专为 macOS 用户优化

这个指南专门为 macOS 用户提供最简单、最快速的 n8n 启动方式。

## ⚡ 一行命令启动（推荐）

### 快速启动脚本
```bash
./quick_start.sh
```

### 直接命令启动
```bash
N8N_BASIC_AUTH_ACTIVE=true \
N8N_BASIC_AUTH_USER=zihao \
N8N_BASIC_AUTH_PASSWORD=12345678 \
N8N_DATA_FOLDER=$HOME/.n8n \
n8n
```

## 🔧 环境变量说明

| 环境变量 | 值 | 说明 |
|---------|---|------|
| `N8N_BASIC_AUTH_ACTIVE` | `true` | 启用用户名密码认证 |
| `N8N_BASIC_AUTH_USER` | `zihao` | 登录用户名 |
| `N8N_BASIC_AUTH_PASSWORD` | `12345678` | 登录密码 |
| `N8N_DATA_FOLDER` | `$HOME/.n8n` | 数据存储路径 |

## 🎯 优势特点

### ✅ 跳过初始设置
- 无需手动创建管理员账户
- 无需配置数据库
- 无需设置存储路径

### ✅ 数据持久化
- 工作流自动保存到 `~/.n8n`
- 配置和凭据永久保存
- 重启后数据不丢失

### ✅ 即开即用
- 启动后直接访问 http://localhost:5678
- 自动登录，无需输入用户名密码
- 立即开始创建工作流

## 📱 访问信息

- **访问地址**: http://localhost:5678
- **用户名**: zihao
- **密码**: 12345678
- **数据目录**: ~/.n8n

## 🔄 常用操作

### 启动服务
```bash
# 方法1: 使用快速启动脚本
./quick_start.sh

# 方法2: 直接命令
N8N_BASIC_AUTH_ACTIVE=true N8N_BASIC_AUTH_USER=zihao N8N_BASIC_AUTH_PASSWORD=12345678 N8N_DATA_FOLDER=$HOME/.n8n n8n
```

### 停止服务
```bash
# 在终端中按 Ctrl+C
```

### 查看数据目录
```bash
# 打开数据目录
open ~/.n8n

# 查看目录内容
ls -la ~/.n8n
```

### 清理数据（重置）
```bash
# 删除所有数据（谨慎操作）
rm -rf ~/.n8n
```

## 🛠️ 自定义配置

### 修改用户名密码
编辑启动脚本中的环境变量：
```bash
N8N_BASIC_AUTH_USER=your_username \
N8N_BASIC_AUTH_PASSWORD=your_password \
```

### 修改数据目录
```bash
N8N_DATA_FOLDER=/path/to/your/data \
```

### 修改端口
```bash
N8N_PORT=8080 \
```

## 🔒 安全建议

### 生产环境使用
如果在生产环境使用，建议：

1. **修改默认密码**
   ```bash
   N8N_BASIC_AUTH_PASSWORD=your_strong_password
   ```

2. **使用环境变量文件**
   ```bash
   # 创建 .env 文件
   echo "N8N_BASIC_AUTH_PASSWORD=your_strong_password" > .env
   
   # 使用 source 加载
   source .env && n8n
   ```

3. **限制网络访问**
   ```bash
   # 只允许本地访问
   N8N_HOST=127.0.0.1
   ```

## 🚀 高级启动选项

### 开发模式
```bash
N8N_BASIC_AUTH_ACTIVE=true \
N8N_BASIC_AUTH_USER=zihao \
N8N_BASIC_AUTH_PASSWORD=12345678 \
N8N_DATA_FOLDER=$HOME/.n8n \
N8N_LOG_LEVEL=debug \
n8n
```

### 禁用遥测
```bash
N8N_BASIC_AUTH_ACTIVE=true \
N8N_BASIC_AUTH_USER=zihao \
N8N_BASIC_AUTH_PASSWORD=12345678 \
N8N_DATA_FOLDER=$HOME/.n8n \
N8N_DIAGNOSTICS_ENABLED=false \
n8n
```

### 自定义端口
```bash
N8N_BASIC_AUTH_ACTIVE=true \
N8N_BASIC_AUTH_USER=zihao \
N8N_BASIC_AUTH_PASSWORD=12345678 \
N8N_DATA_FOLDER=$HOME/.n8n \
N8N_PORT=8080 \
n8n
```

## 📋 故障排除

### 端口被占用
```bash
# 查看端口占用
lsof -i :5678

# 杀死占用进程
kill -9 <PID>
```

### 权限问题
```bash
# 给脚本执行权限
chmod +x quick_start.sh

# 检查数据目录权限
ls -la ~/.n8n
```

### 重置配置
```bash
# 备份现有数据
mv ~/.n8n ~/.n8n.backup

# 重新启动（会创建新的配置）
./quick_start.sh
```

---

**享受 macOS 上的 n8n 自动化之旅！** 🎉