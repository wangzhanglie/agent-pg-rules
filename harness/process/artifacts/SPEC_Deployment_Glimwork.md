# SPEC: 安全部署方案 - Volo AI to `volo.glimwork.com`

## 1. 现状评估
- **当前环境**: 本地/开发服务器 (`iZ8ps1xeife5grdpmqvinfZ`)
- **目标环境**: 即当前机器。
- **域名解析**: 业务架构为“泛解析/子域名路由”模式。`glimwork.com` 主业务在其他机器，我们这台机器需要独立承接 `volo.glimwork.com` 流量。
- **核心红线**: 确保部署只绑定对应子域名，不占用 80/443 全局端口（如果该机器有其他共用业务），或者通过本地 Nginx 仅反代 `volo` 子域名。

## 2. 隔离部署策略 (Docker-based + Nginx)
我们将采用“**容器化部署 + 独立 Nginx Server Block 拦截**”的隔离模式。

### 阶段 A: 本地构建与打包
1. 利用仓库自带的 `Dockerfile` 和 `docker-compose.yml`。
2. 确保 PostgreSQL 16 和 Redis 7 与 Next.js 服务同在一个 Docker 网络，宿主机不直接装库。

### 阶段 B: 网络与 Nginx 隔离
1. **Docker 端口映射**: 仅暴露 3000 端口至本地 `127.0.0.1:3100`。
2. **Nginx 配置**:
   - 如果机器已有 Nginx，在 `/etc/nginx/conf.d/` 新建 `volo.glimwork.com.conf`。
   - 配置 `server_name volo.glimwork.com;` 并 `proxy_pass` 至 3100 端口。

## 3. 部署动作规划
等待老板提供目标服务器的部署通道（如 SSH 凭证、飞书发文件包、或自动 CI/CD 接入）。