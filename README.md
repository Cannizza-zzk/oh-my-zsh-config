# 🚀 Oh-My-Zsh config

> 个人 Zsh / Oh-My-Zsh 配置文件，支持一键部署到服务器。

---

## 📁 目录结构

```
zsh-config/
├── .zshrc                    # Zsh 主配置
├── .zshenv                   # 环境变量
├── .zsh_aliases              # 别名配置
├── .zsh_functions            # 自定义函数
├── oh-my-zsh-custom/         # Oh-My-Zsh 自定义目录
│   ├── themes/               # 自定义主题
│   └── plugins/              # 自定义插件
├── install.sh                # 一键安装脚本
└── README.md
```

---

## ⚡ 快速开始

### 环境要求

- Git
- Zsh
- curl 或 wget

### 一键安装

```bash
git clone https://github.com/yourname/oh-my-zsh-config.git ~/oh-my-zsh-config
cd ~/oh-my-zsh-config && chmod +x install.sh && ./install.sh
```

安装完成后重启终端，或执行：

```bash
source ~/.zshrc
```

---

## 📦 包含内容

### Shell 插件

| 插件 | 说明 |
|------|------|
| `git` | Git 命令缩写 |
| `zsh-autosuggestions` | 命令自动补全建议 |
| `zsh-syntax-highlighting` | 命令语法高亮 |
| `z` | 目录快速跳转 |

> 第三方插件会由 `install.sh` 自动 clone，无需手动安装。

### 主题

使用 [主题名称](主题链接) 主题。

---

## 🔧 安装脚本做了什么

```
1. 检测并安装 Oh-My-Zsh
2. 自动 clone 第三方插件
3. 将配置文件软链接到 $HOME
4. 同步自定义主题和插件
5. 将默认 Shell 切换为 Zsh
```

---

## 🔄 更新配置

在任意已部署的机器上执行：

```bash
cd ~/oh-my-zsh-config
git pull
./install.sh
```

---

## ➕ 添加新配置

```bash
# 1. 修改配置文件
vim ~/oh-my-zsh-config/.zshrc

# 2. 提交到仓库
cd ~/oh-my-zsh-config
git add .
git commit -m "feat: 添加 xxx 配置"
git push
```

---

## ⚠️ 注意事项

- `.zshrc` 中**不要**存放密码、Token、私有地址等敏感信息
- 敏感配置请放在 `~/.zshrc.local`（已加入 `.gitignore`，不会被提交）
- 路径统一使用 `$HOME` 变量，避免硬编码用户名

### 本地私有配置

如需在某台机器上添加独有配置，可创建 `~/.zshrc.local`，
该文件会被 `.zshrc` 自动加载，且不纳入版本控制：

```bash
# 在 .zshrc 末尾已包含以下加载逻辑
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
```

---

## 📄 License

[MIT](./LICENSE) © Cannizza-zzk