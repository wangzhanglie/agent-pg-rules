# HARNESS 交付与验收闭环流程 (V2.0)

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
