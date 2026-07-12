# HARNESS 交付与验收闭环流程 (V3.0)

本流程为 OPC 产品开发与生产交付的最高准则，彻底摒弃本地 Mock 验收，强制实行公网端到端全链路验证。

## 1. 物理环境审计 (Pre-check)
使用 `ls -laR` 审计物理环境，确认挂载情况，确保生产容器镜像独立构建。

## 2. 配置隔离核验 (Env-Validation)
核验 `docker-compose.yml` 环境变量，确认 `production` 模式，强制系统级禁用所有 Mock 变量。

## 3. 原子化清理 (Atomic-Purge)
执行 `docker compose down` + `docker network prune` + `docker image prune -f`，彻底清除缓存。

## 4. 构建与签名验证 (Verified-Build)
执行 `docker compose up --build -d --force-recreate`，校验包版本。

## 5. 本地沙箱集成测试 (Local-Integration)
在容器内发起 localhost 测试，确保服务进程存活且端口监听正常。

## 6. 【核心】公网 E2E API 黑盒断言 (Public-API-Audit)
必须从外网执行 `curl` 直接请求公网域名（如 `https://volo.glimwork.com/api/...`）。
- **红线**：严禁使用本地地址 (`127.0.0.1`) 充当验收证据。
- **要求**：必须返回 200 OK 及真实数据库写入结果，遇到 404/500 直接判定构建失败。

## 7. 【核心】公网 E2E UI 交互审计 (Public-UI-Audit)
利用 Browser 自动化工具直接访问公网域名，模拟真实用户的完整闭环操作（如：输入账号 -> 点击注册 -> 验证跳转与 Token 获取）。
- **红线**：严禁仅看页面静态渲染成功就判定 UI 正常，必须跑通核心交互流。

## 8. Subagent 交付凭证签署 (Delivery-Signoff)
所有 Agent 提交真实的公网测试截图、公网 curl 日志。汇总为 `DELIVERY_REPORT.md`。