# AI 视觉看图管家

上传图片，使用 AI Builders 的 `gemini-3.8-flash` 分析类别、核心文字、结构化标签和命名建议。

## 启动

安装 [uv](https://docs.astral.sh/uv/) 后，在项目目录运行：

```bash
cp .env.example .env  # 首次配置；已有 .env 时不要覆盖
# 编辑 .env，填入 AI_BUILDER_TOKEN
uv run uvicorn app:app --host 127.0.0.1 --port 8000
```

访问 http://127.0.0.1:8000 。按 Ctrl+C 停止。支持 JPEG、PNG、WEBP、GIF，最大 10 MB。

图片会经本地后端发送至 AI Builders 模型服务进行分析；不要上传不愿发送给该服务的内容。后端不会主动保存上传的图片或分析结果。密钥只保存在本地 `.env`，不会发送给浏览器。`.gitignore` 排除了密钥、虚拟环境及常见图片格式；Git 不会自动忽略此前已经被跟踪的文件。

## 云端部署

部署平台从公开 GitHub 仓库读取 Dockerfile，并自动注入 `AI_BUILDER_TOKEN`。容器监听平台提供的 `PORT`，单个进程同时提供网页和 API。公开部署后，任何能访问网址的人都可以调用图片分析并消耗该令牌的额度；请仅在接受这一点后上线。
