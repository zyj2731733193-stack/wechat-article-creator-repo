# WeChat Article Creator - 微信公众号文章发布技能

## 📁 目录结构

```
wechat-article-creator/
├── SKILL.md                    # 技能主文件（必需）
└── (其他可选文件)
```

---

## 🔧 配置文件位置

### 1. 技能文件位置

| 类型 | 路径 | 说明 |
|------|------|------|
| **系统技能目录** | `~/.npm/_npx/8718c3904bb5fece/node_modules/openclaw/skills/wechat-article-creator/` | WebUI 显示用 |
| **用户技能目录** | `~/.openclaw/skills/wechat-article-creator/` | 用户自定义 |
| **工作区技能目录** | `~/.openclaw/workspace/skills/wechat-article-creator/` | 版本控制用 |

### 2. 微信凭据配置

**文件**: `~/.openclaw/.env`

```bash
WECHAT_APPID=YOUR_WECHAT_APPID
WECHAT_SECRET=YOUR_WECHAT_APP_SECRET
```

---

## ✨ 核心功能

### 1. AI 自动生成文章
- 根据主题搜索资料
- 生成结构化公众号文章
- 自动排版美化

### 2. AI 自动生成配图 ⭐ **新增**
- **封面图**：900×383 像素，自动匹配主题风格
- **正文配图**：根据章节内容生成，每 500 字 1 张
- **自动上传**：图片上传到微信素材库并获取 media_id

### 3. 一键发布
- 直接发布到公众号草稿箱
- 返回发布结果和后台链接

---

## 📋 SKILL.md 格式规范

```markdown
---
name: wechat-article-creator
description: 根据主题自动生成微信公众号文章草稿并支持直接发布到公众号后台。
---

# WeChat Article Creator Skill

## 功能流程
主题 → 搜索内容 → AI生成配图 → AI总结 → 排版美化 → 上传图片到微信素材库 → 直接发布到公众号草稿箱

## 前置配置
- AppID: YOUR_WECHAT_APPID
- 凭据存储: ~/.openclaw/.env
- IP 白名单: 已配置

## 使用方法
直接告诉我你想写的主题：
> "帮我写一篇关于人工智能发展趋势的公众号文章"

### 可选参数
- 字数：默认 1500 字
- 风格：轻松科普 / 专业分析 / 故事化
- 配图数量：默认 3-5 张
- 封面风格：科技感 / 商务风 / 温馨风
- 作者署名

## AI 图片生成策略
### 封面图
- 尺寸：900×383 像素
- 风格：根据主题自动匹配

### 正文配图
- 数量：每 500 字 1 张
- 位置：插入对应章节
- 提示词：自动提取核心概念生成英文提示词

## API 调用说明
- 获取 access_token: GET /cgi-bin/token
- 上传图片: POST /cgi-bin/media/uploadimg
- 发布草稿: POST /cgi-bin/draft/add

## 注意事项
- 生成内容建议人工审核后再发布
- 遵守微信内容规范
- AI 生成图片可能需要一定时间
```

---

## 🚀 使用流程

### 用户操作流程

```
用户输入主题
    ↓
AI 搜索相关资料
    ↓
AI 生成封面图提示词 → 生成封面图
    ↓
AI 生成正文配图提示词 → 生成配图
    ↓
生成公众号风格文章（HTML 格式，含图片）
    ↓
上传所有图片到微信素材库
    ↓
调用微信 API 发布到草稿箱
    ↓
返回发布结果和后台链接
```

### 图片生成流程

```
1. 分析文章主题和章节内容
   ↓
2. 提取核心关键词
   ↓
3. 生成英文提示词（DALL-E / Midjourney 格式）
   ↓
4. 添加风格修饰词
   ↓
5. 调用 AI 生成图片
   ↓
6. 保存图片到本地
   ↓
7. 上传到微信素材库
   ↓
8. 获取 media_id 插入文章
```

---

## 🎨 AI 图片生成示例

### 输入主题
> "新能源汽车市场分析"

### 生成的封面图提示词
```
A futuristic electric vehicle charging station at sunset, 
with sleek modern EVs lined up, glowing blue energy streams, 
clean minimalist design, professional business illustration style, 
wide banner format 900x383, vibrant colors, high tech atmosphere
```

### 生成的正文配图提示词

| 章节 | 提示词 |
|------|--------|
| 市场增长 | `Electric vehicle sales growth chart, upward trending graph with EV icons, clean infographic style, blue and green color scheme, professional business illustration` |
| 技术对比 | `Comparison of battery technologies, lithium-ion vs solid-state, technical illustration, cutaway view showing internal structure, modern flat design` |
| 竞争格局 | `Global EV manufacturers competition, world map with company logos, market share visualization, professional business graphic, clean design` |

---

## 📁 当前已部署位置

### 系统技能目录（WebUI 显示）
```
~/.npm/_npx/8718c3904bb5fece/node_modules/openclaw/skills/wechat-article-creator/
└── SKILL.md
```

### 用户技能目录
```
~/.openclaw/skills/wechat-article-creator/
└── SKILL.md
```

### 工作区技能目录（版本控制）
```
~/.openclaw/workspace/skills/wechat-article-creator/
├── SKILL.md
└── README.md
```

### 微信凭据
```
~/.openclaw/.env
```

### 文档记录
```
~/.openclaw/workspace/AGENTS.md
```

---

## 🔑 微信公众号配置

### 已配置信息
- **AppID**: `YOUR_WECHAT_APPID`
- **AppSecret**: `YOUR_WECHAT_APP_SECRET`
- **IP 白名单**: 已配置当前服务器 IP

### 微信公众平台设置
1. 登录 https://mp.weixin.qq.com/
2. 开发 → 基本配置 → 启用开发者模式
3. IP 白名单 → 添加服务器 IP
4. 素材管理 → 上传封面图获取 media_id

---

## 📝 文章格式

### 生成内容结构
1. **封面图** - AI 生成，自动上传配置
2. **标题** - 吸引眼球
3. **导语** - 引导读者
4. **正文** - 结构化内容（小标题、重点、案例、配图）
5. **结语** - 总结 + 互动引导

### 排版样式
- 重点文字标红
- 引用框
- 分隔线
- 小标题加粗
- 段落间距优化
- **图片自适应宽度**
- **图片下方添加说明文字**

---

## ⚠️ 注意事项

1. **内容审核** - 生成内容建议人工审核后再发布
2. **规范遵守** - 遵守微信内容规范，避免违规内容
3. **API 限额** - 每日 API 调用有额度限制
4. **手动群发** - 草稿箱中的文章需要手动群发
5. **图片生成时间** - AI 生成图片可能需要一定时间，请耐心等待
6. **图片版权** - AI 生成图片通常无版权限制，但建议确认使用条款

---

## 🔗 相关链接

- [微信公众平台](https://mp.weixin.qq.com/)
- [微信 API 文档](https://developers.weixin.qq.com/doc/offiaccount/Getting_Started/Overview.html)
- OpenClaw WebUI: http://127.0.0.1:18789/

---

## 🛠️ 维护命令

```bash
# 查看技能目录
ls ~/.npm/_npx/8718c3904bb5fece/node_modules/openclaw/skills/wechat-article-creator/

# 编辑技能文件
nano ~/.npm/_npx/8718c3904bb5fece/node_modules/openclaw/skills/wechat-article-creator/SKILL.md

# 查看微信凭据
cat ~/.openclaw/.env

# 重启 Gateway
openclaw gateway restart
```

---

## 🆕 更新日志

### 2026-03-31
- ✅ 新增 AI 自动生成封面图功能
- ✅ 新增 AI 自动生成正文配图功能
- ✅ 新增图片自动上传到微信素材库功能
- ✅ 优化文章排版，支持图片自适应
- ✅ 更新 SKILL.md 文档，添加图片生成策略说明
