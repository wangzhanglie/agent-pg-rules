# HARNESS 交付与验收闭环流程 (V2.1)

本流程为 OPC 产品开发与生产交付的最高准则，任何变更必须严格闭环。

## 1. 物理环境审计 (Pre-check)
使用 `ls -laR` 审计物理环境，确认挂载情况，确保生产容器镜像独立构建。

## 2. 配置隔离核验 (Env-Validation)
核验 `docker-compose.yml` 环境变量，确认 `production` 模式且 `mockMode` 为 `false`。

## 3. 原子化清理 (Atomic-Purge)
`docker compose down` + `docker network prune` + `docker image prune -f`，彻底清除缓存残留。

## 4. 构建与签名验证 (Verified-Build)
执行 `docker compose up --build -d --force-recreate`，并校验核心包版本一致性。

## 5. 服务端物理断言 (CURL-Assertions)
使用 `curl -v` 执行真实黑盒测试，验证接口状态、响应头及非 Mock 真实数据。

## 6. 前端交互行为审计 (UI-Auditing)
利用 `Browser` 截屏审计 DOM 结构，验证 UI 变更及交互触发准确性。

## 7. Subagent 全量交付验证 (Subagent-Verification)
各子 Agent (Env Watcher, Logic Assertor, Visual Auditor, Security Guard) 签署验收契约，汇总 `DELIVERY_REPORT.md`。

## 8. 公网真机验收步骤 (Public-Facing Audit) [V2.1 新增]
- **强制规定**：本地验收通过后，必须在公网通过 `curl` 探测真实 Response Header 和 Body，排查强制跳转脚本。
- **验收门槛**：除非公网 URL 的 Response 不含强制跳转逻辑且返回正确鉴权状态，否则严禁报告“修复完成”。
- **历史栈验证**：验证所有页面跳转均通过 `next/router` 管理，确保浏览器历史栈正常工作，返回上一页功能可用。
