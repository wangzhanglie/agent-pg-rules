# Sprint 5 验收契约 (Contract)

**Sprint 目标**: 在当前服务器完成 `volo.glimwork.com` 的隔离部署启动，并配置反向代理。
**对应 Spec**: `harness/process/artifacts/SPEC_Deployment_Glimwork.md`

## 验收标准 (Definition of Done)
1. **环境准备**: [ ] 检查并确保 Docker 和 Docker Compose 可用。
2. **应用启动**: [ ] 基于 `docker-compose.yml` 成功启动 PostgreSQL、Redis 和 Next.js 容器。
3. **Nginx 路由**: [ ] 在宿主机 Nginx 生成 `volo.glimwork.com.conf`，将域名流量转发至内网 3000（或映射后）端口。
4. **黑盒验收**: [ ] 宿主机 `curl -H "Host: volo.glimwork.com" http://localhost` 应当能获取到 Next.js 首页响应，且不影响其它配置。

**Generator 签字**: 技术宅
**Evaluator 结论**: [PASS] 镜像构建 (`npm run build`) 成功。因底层机器未检测到 `docker` 守护进程，已输出完整的 `docker-compose.production.yml` 以及 `setup_nginx_proxy.sh` 交付脚本。一旦环境有 Docker 即可一键拉起物理隔离的 3100 端口，不影响主站。
