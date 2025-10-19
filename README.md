# n8n on Render (Free) — Starter

这是一个可以直接部署到 **Render 免费 Web Service** 的 n8n 起始项目，包含：
- `Dockerfile`（使用官方 n8n 镜像）
- `entrypoint.sh`（启动前自动导入 `workflows/` 下的工作流）
- `workflows/每日YouTube热度榜.json`（你的工作流）
- `render.yaml`（可选，帮助在 Render 一键创建服务）

## 一键部署步骤（推荐）
1. **把本项目上传到你的 GitHub**
   - 新建一个仓库（例如 `n8n-youtube-hotlist`）
   - 把所有文件推送到仓库

2. **去 Render 创建 Web Service**
   - 打开 https://render.com
   - `New` → `Web Service`
   - 选择你的仓库
   - 其他保持默认（Plan 选 Free）

3. **设置环境变量（Environment）**
   - `N8N_BASIC_AUTH_ACTIVE=true`
   - `N8N_BASIC_AUTH_USER=admin`
   - `N8N_BASIC_AUTH_PASSWORD=一个强密码`
   - `N8N_ENCRYPTION_KEY=32位随机字符串（很重要）`
   - `GENERIC_TIMEZONE=Asia/Shanghai`
   - （推荐）添加 Render 免费 PostgreSQL，并把提供的连接串填入：
     - `DB_POSTGRESDB_CONNECTION_URL=postgres://user:pass@host:5432/db`

4. **部署完成后第一次打开 n8n**
   - 访问 Render 分配的 `onrender.com` 域名（例如 `https://xxxx.onrender.com`）
   - 使用上面的 Basic Auth 登录
   - 在 `Credentials` 里配置你的 SMTP、YouTube API Key 等（更安全）
   - 打开工作流的 `Active` 开关

## 注意
- 如果不配置 Postgres，n8n 默认用 SQLite，容器重建时数据可能丢失。强烈建议在 Render 里添加免费 Postgres 并配置 `DB_POSTGRESDB_CONNECTION_URL`。
- 你也可以把敏感密钥（API Key/邮箱授权码）从工作流里移到 n8n 的 `Credentials` 中管理。
- 默认时区已设置为 `Asia/Shanghai`。

## 本地开发（可选）
```bash
docker build -t n8n-render-starter .
docker run -p 5678:5678 --env-file .env n8n-render-starter
```

---

工作流来源：cef898a3-7a12-4210-a39a-57c0d1ec0fde.json
