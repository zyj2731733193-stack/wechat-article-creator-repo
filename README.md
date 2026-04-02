# 🚀 WeChat Article Creator (AI 文章助手)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenClaw](https://img.shields.io/badge/Platform-OpenClaw-FF4500.svg)](https://github.com/openclaw/openclaw)
[![AI Engine](https://img.shields.io/badge/Images-DALL--E%203-blue.svg)](https://openai.com/dall-e-3)

**一键生成 AI 图文并自动发布到微信公众号草稿箱。**

该 Skill 结合了 DALL-E 3 的强大绘图能力与微信公众号 API，旨在为内容创作者提供全自动的工作流：从主题构思到精美配图，再到排版发布，全程无需人工干预。

---

## ✨ 功能特性

- **🤖 AI 自动配图**：调用 OpenAI DALL-E 3 生成高质量封面及正文插图。
- **📝 动态排版**：自动将 Markdown 内容转换为符合微信审美的 HTML 格式。
- **📤 自动发布**：直接推送到公众号后台“草稿箱”，支持预览与二次编辑。
- **🛡️ 隐私保护**：基于环境变量 (`.env`) 管理 API 凭据，代码不包含任何硬编码密钥。
- **⚡ 极速部署**：支持 OpenClaw 环境下的一键集成。

---

## 🛠️ 环境要求

在使用此 Skill 之前，请确保您具备以下条件：

1.  **微信公众号**：建议为**已认证的服务号**。
    *   *注：未认证的个人号无法使用草稿箱 API，建议使用浏览器模式。*
2.  **OpenAI API Key**：需具备 DALL-E 3 使用权限。
3.  **OpenClaw**：已安装并配置好工作区。
4.  **IP 白名单**：确保您的服务器出口 IP 已加入微信基本配置的白名单。

---

## 🚀 快速开始

### 1. 安装 Skill

将本项目克隆到您的 OpenClaw `skills` 目录下：

```bash
cd ~/.openclaw/workspace/skills
git clone https://github.com/zyj2731733193-stack/wechat-article-creator-repo.git wechat-article-creator
```

### 2. 配置环境

复制模版文件并填写您的 API 凭据：

```bash
cp .env.example .env
# 使用 nano 或 vim 编辑 .env 并填入 AppID, Secret 和 OpenAI Key
nano .env
```

### 3. 指令运行

在 OpenClaw 聊天窗口中输入：

> “使用 **wechat-article-creator**，帮我写一篇关于 [您的主题] 的文章并发布到公众号。”

---

## 📂 项目结构

```text
.
├── SKILL.md              # OpenClaw 技能描述文件
├── README.md             # 本项目文档
├── .env.example          # 环境变量配置模版
├── LICENSE               # MIT 开源协议
└── scripts
    └── generate_and_publish.sh  # 核心执行脚本
```

---

## 🤝 贡献与支持

欢迎通过 Issue 或 Pull Request 为本项目贡献代码！如果您觉得好用，请给一个 **Star** 🌟。

## 📄 开源协议

本项目采用 [MIT License](LICENSE) 开源协议。

---

*Powered by [OpenClaw](https://github.com/openclaw/openclaw)*
