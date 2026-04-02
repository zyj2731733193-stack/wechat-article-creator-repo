#!/bin/bash
# AI 文章生成 + 图片生成 + 微信发布 完整流程

set -e

# 自动加载环境变量 (如果本地存在 .env)
[ -f "../../.env" ] && export $(grep -v '^#' ../../.env | xargs)
[ -f "../../../.env" ] && export $(grep -v '^#' ../../../.env | xargs)
[ -f "/home/melo/.openclaw/.env" ] && export $(grep -v '^#' /home/melo/.openclaw/.env | xargs)

# 配置 - 优先使用环境变量
WECHAT_APPID="${WECHAT_APPID:-YOUR_WECHAT_APPID}"
WECHAT_SECRET="${WECHAT_SECRET:-YOUR_WECHAT_APP_SECRET}"
OPENAI_KEY="${OPENAI_KEY:-YOUR_OPENAI_KEY}"
WORK_DIR="/tmp/wechat_article_$(date +%s)"
mkdir -p "$WORK_DIR"

echo "🚀 开始创作文章..."
echo "📁 工作目录: $WORK_DIR"
echo "🔑 使用 AppID: ${WECHAT_APPID:0:6}******"

# 1. 生成封面图
echo "🎨 正在生成封面图..."
COVER_PROMPT="A futuristic artificial intelligence concept, glowing neural network visualization with blue and purple colors, digital brain connected to data streams, clean modern tech aesthetic, professional illustration style, high quality"

curl -s https://api.openai.com/v1/images/generations \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $OPENAI_KEY" \
  -d "{
    \"model\": \"dall-e-3\",
    \"prompt\": \"$COVER_PROMPT\",
    \"n\": 1,
    \"size\": \"1792x1024\",
    \"quality\": \"standard\"
  }" > "$WORK_DIR/cover_response.json"

COVER_URL=$(cat "$WORK_DIR/cover_response.json" | grep -o '"url": "[^"]*"' | head -1 | cut -d'"' -f4)

if [ -n "$COVER_URL" ]; then
  curl -sL "$COVER_URL" -o "$WORK_DIR/cover.png"
  echo "✅ 封面图已生成: $WORK_DIR/cover.png"
else
  echo "⚠️ 封面图生成失败，使用默认图片"
fi

# 2. 生成配图1 - 神经网络
echo "🎨 正在生成配图1..."
IMG1_PROMPT="Deep learning neural network layers visualization, abstract digital connections, gradient blue to purple, modern tech infographic style, clean background"

curl -s https://api.openai.com/v1/images/generations \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $OPENAI_KEY" \
  -d "{
    \"model\": \"dall-e-3\",
    \"prompt\": \"$IMG1_PROMPT\",
    \"n\": 1,
    \"size\": \"1024x1024\",
    \"quality\": \"standard\"
  }" > "$WORK_DIR/img1_response.json"

IMG1_URL=$(cat "$WORK_DIR/img1_response.json" | grep -o '"url": "[^"]*"' | head -1 | cut -d'"' -f4)
[ -n "$IMG1_URL" ] && curl -sL "$IMG1_URL" -o "$WORK_DIR/img1.png" && echo "✅ 配图1已生成"

# 3. 生成配图2 - 行业应用
echo "🎨 正在生成配图2..."
IMG2_PROMPT="AI applications in various industries collage, healthcare robot, smart finance, education technology, autonomous vehicles, modern flat illustration style, vibrant colors, professional business graphic"

curl -s https://api.openai.com/v1/images/generations \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $OPENAI_KEY" \
  -d "{
    \"model\": \"dall-e-3\",
    \"prompt\": \"$IMG2_PROMPT\",
    \"n\": 1,
    \"size\": \"1024x1024\",
    \"quality\": \"standard\"
  }" > "$WORK_DIR/img2_response.json"

IMG2_URL=$(cat "$WORK_DIR/img2_response.json" | grep -o '"url": "[^"]*"' | head -1 | cut -d'"' -f4)
[ -n "$IMG2_URL" ] && curl -sL "$IMG2_URL" -o "$WORK_DIR/img2.png" && echo "✅ 配图2已生成"

# 4. 获取微信 access_token
echo "🔑 获取微信 access_token..."
TOKEN_RESPONSE=$(curl -s "https://api.weixin.qq.com/cgi-bin/token?grant_type=client_credential&appid=$WECHAT_APPID&secret=$WECHAT_SECRET")
ACCESS_TOKEN=$(echo "$TOKEN_RESPONSE" | grep -o '"access_token":"[^"]*"' | cut -d'"' -f4)

if [ -z "$ACCESS_TOKEN" ]; then
  echo "❌ 获取 access_token 失败"
  exit 1
fi
echo "✅ access_token 获取成功"

# 5. 上传封面图到微信
echo "📤 上传封面图到微信..."
if [ -f "$WORK_DIR/cover.png" ]; then
  COVER_MEDIA=$(curl -s -F "media=@$WORK_DIR/cover.png" "https://api.weixin.qq.com/cgi-bin/material/add_material?access_token=$ACCESS_TOKEN&type=image" | grep -o '"media_id":"[^"]*"' | head -1 | cut -d'"' -f4)
  echo "✅ 封面图已上传: $COVER_MEDIA"
else
  # 使用默认素材
  COVER_MEDIA="P-n-mbCFe-9T7JWvFoTjQv4kAX_aa7cprppmrfT95XhYkghMVGqWbdsrZIlis7Vv"
  echo "⚠️ 使用默认封面图"
fi

# 6. 上传正文配图
echo "📤 上传正文配图..."
IMG1_MEDIA=""
IMG2_MEDIA=""

if [ -f "$WORK_DIR/img1.png" ]; then
  IMG1_MEDIA=$(curl -s -F "media=@$WORK_DIR/img1.png" "https://api.weixin.qq.com/cgi-bin/material/add_material?access_token=$ACCESS_TOKEN&type=image" | grep -o '"media_id":"[^"]*"' | head -1 | cut -d'"' -f4)
  echo "✅ 配图1已上传: $IMG1_MEDIA"
fi

if [ -f "$WORK_DIR/img2.png" ]; then
  IMG2_MEDIA=$(curl -s -F "media=@$WORK_DIR/img2.png" "https://api.weixin.qq.com/cgi-bin/material/add_material?access_token=$ACCESS_TOKEN&type=image" | grep -o '"media_id":"[^"]*"' | head -1 | cut -d'"' -f4)
  echo "✅ 配图2已上传: $IMG2_MEDIA"
fi

# 7. 发布文章
echo "📝 发布文章到公众号..."

ARTICLE_CONTENT="<h2><strong>🚀 一、大模型技术进入应用爆发期</strong></h2><p>2025年，以GPT、Claude为代表的大语言模型已从技术探索走向规模化商用。<span style=\"color:#ff6b6b;\">多模态能力</span>成为标配。</p><p><img src=\"$IMG1_MEDIA\"></p><h2><strong>💼 二、垂直行业应用全面开花</strong></h2><p>大模型正在深度赋能各行各业：医疗、金融、教育、内容创作...</p><p><img src=\"$IMG2_MEDIA\"></p><h2><strong>🔮 三、未来展望</strong></h2><p>AI正在经历从\"工具\"到\"伙伴\"的质变。</p><p style=\"text-align:center;color:#666;\">— 欢迎评论交流 —</p>"

PAYLOAD=$(cat <<EOF
{
  "articles": [{
    "title": "2025人工智能发展趋势：AI配图完整版",
    "author": "AI观察家",
    "digest": "AI自动生成文章+配图完整演示，大模型时代的产业变革与机遇",
    "content": "$ARTICLE_CONTENT",
    "thumb_media_id": "$COVER_MEDIA"
  }]
}
EOF
)

curl -s -X POST \
  "https://api.weixin.qq.com/cgi-bin/draft/add?access_token=$ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d "$PAYLOAD" > "$WORK_DIR/publish_response.json"

MEDIA_ID=$(cat "$WORK_DIR/publish_response.json" | grep -o '"media_id":"[^"]*"' | head -1 | cut -d'"' -f4)

if [ -n "$MEDIA_ID" ]; then
  echo ""
  echo "🎉 文章发布成功！"
  echo "📄 Media ID: $MEDIA_ID"
  echo "📁 工作文件保存在: $WORK_DIR"
else
  echo "❌ 发布失败"
  cat "$WORK_DIR/publish_response.json"
fi
