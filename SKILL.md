---
name: wechat-article-creator
description: 根据主题自动生成微信公众号文章草稿，包含AI自动生成配图和封面图，并支持直接发布到公众号后台。Use when a user asks to create or publish WeChat official account articles with AI-generated images, 公众号文章创作, 微信文章发布, or AI配图生成.
---

# WeChat Article Creator Skill

根据主题自动生成微信公众号文章草稿，**AI自动生成配图和封面图**，并支持直接发布到公众号后台。

## 功能流程

主题 → 搜索内容 → **AI生成配图** → AI总结 → 排版美化 → **上传图片到微信素材库** → 直接发布到公众号草稿箱

## 前置配置

### 微信凭据（必需）
```bash
WECHAT_APPID=YOUR_WECHAT_APPID
WECHAT_SECRET=YOUR_WECHAT_APP_SECRET
```

### AI 图片生成配置（可选，默认使用系统能力）
```bash
# 可选：配置图片生成服务
# 支持：dall-e-3, midjourney, stable-diffusion 等
IMAGE_GEN_PROVIDER=system  # system 使用系统默认
```

存储位置：`~/.openclaw/.env`

## 使用方法

### 基础用法

直接告诉我你想写的主题：

> "帮我写一篇关于人工智能发展趋势的公众号文章"

### 高级选项

可以指定以下参数：

- **字数**：默认 1500 字，可指定如 "2000字"
- **风格**：如 "轻松科普"、"专业分析"、"故事化"
- **作者署名**：如 "职场君"
- **配图数量**：默认 3-5 张，可指定 "配图2张"
- **封面风格**：如 "科技感"、"商务风"、"温馨风"

### 完整示例

> "写一篇关于新能源汽车市场分析的公众号文章，2000字，专业分析风格，配图3张，封面科技感，作者署名：汽车观察家"

## 输出格式

生成的文章包含：

1. **封面图**：AI 根据主题生成的封面图（自动上传并配置）
2. **标题**：吸引眼球的标题
3. **导语**：引导读者进入正文的引言
4. **正文**：结构化内容（小标题、重点、案例）
   - 每个章节自动匹配 AI 生成的配图
5. **结语**：总结 + 互动引导

## AI 图片生成策略

### 封面图生成
- **尺寸**：900×383 像素（公众号封面推荐尺寸）
- **风格**：根据文章主题自动匹配
- **内容**：提取文章核心关键词生成视觉图

### 正文配图生成
- **数量**：根据文章长度自动计算（每 500 字 1 张图）
- **位置**：插入到对应章节
- **风格**：与封面风格保持一致
- **提示词策略**：
  1. 提取章节核心概念
  2. 生成英文提示词（更适合 AI 理解）
  3. 添加风格修饰词
  4. 生成图片

### 图片上传流程
```
AI 生成图片 → 保存本地 → 上传到微信素材库 → 获取 media_id → 插入文章
```

## 排版样式

自动应用的公众号样式：

- 重点文字标红
- 引用框
- 分隔线
- 小标题加粗
- 段落间距优化
- **图片自适应宽度**
- **图片下方添加说明文字**

## 发布流程

1. **你提供主题** → 我分析需求
2. **搜索资料** → 获取最新信息
3. **生成封面图** → AI 创作封面并上传
4. **生成正文配图** → 为每个章节生成配图
5. **生成文章** → 结构化内容 + 图片插入
6. **上传图片** → 所有图片上传到微信素材库
7. **发布草稿** → 调用微信 API 发布
8. **返回结果** → 发布成功提示 + 后台链接

## API 调用说明

### 微信公众号 API
- **获取 access_token**: `GET /cgi-bin/token`
- **上传图片**: `POST /cgi-bin/media/uploadimg`
- **上传永久素材**: `POST /cgi-bin/material/add_material`
- **发布草稿**: `POST /cgi-bin/draft/add`

### AI 图片生成
- **系统默认**: 使用配置的图像生成模型
- **提示词优化**: 自动将中文概念转为英文提示词

## 图片生成示例

### 输入主题
> "新能源汽车市场分析"

### 生成的封面图提示词
```
A futuristic electric vehicle charging station at sunset, 
with sleek modern EVs lined up, glowing blue energy streams, 
clean minimalist design, professional business illustration style, 
wide banner format 900x383, vibrant colors, high tech atmosphere
```

### 生成的正文配图提示词（示例）
1. **市场增长图**: "Electric vehicle sales growth chart, 
   upward trending graph with EV icons, clean infographic style, 
   blue and green color scheme"

2. **技术对比图**: "Comparison of battery technologies, 
   lithium-ion vs solid-state, technical illustration, 
   cutaway view showing internal structure"

3. **竞争格局图**: "Global EV manufacturers competition, 
   world map with company logos, market share visualization, 
   professional business graphic"

## 注意事项

- **生成内容建议人工审核后再发布**
- **遵守微信内容规范，避免违规内容**
- **每日 API 调用有额度限制**
- **草稿箱中的文章需要手动群发**
- **AI 生成图片可能需要一定时间，请耐心等待**
- **图片版权**：AI 生成图片通常无版权限制，但建议确认使用条款

## 依赖

- 无需额外依赖，使用系统内置工具
- 自动处理 access_token 获取和刷新
- 自动处理图片生成和上传

## 故障排除

### 图片生成失败
- 检查网络连接
- 尝试简化主题描述
- 手动指定配图数量

### 图片上传失败
- 检查微信凭据是否有效
- 确认 IP 白名单已配置
- 检查图片格式（支持 JPG、PNG）

### 发布失败
- 检查 access_token 是否过期
- 确认封面图 media_id 有效
- 检查文章内容是否符合规范
