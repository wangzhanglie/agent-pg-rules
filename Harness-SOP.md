# 自动化研发交付闭环流程规范 (Harness Subagent SOP)

本规范定义了基于 Subagent 协作的研发流水线，旨在通过职责分离和闭环验证，确保生产环境的绝对严谨与可控。

## 1. 架构角色 (Roles)
- **Main Agent (CTO)**: 负责流程调度、需求规划、Evidence 交付审核。严禁直接执行物理操作。
- **Planner-Agent**: 负责将指令转化为“验收契约 (Contract)”。
- **Generator-Agent**: 负责代码物理实现与容器构建。
- **Evaluator-Agent**: 负责黑盒全路径验收，拥有对流程的“一票否决权”。

## 2. 闭环执行流程 (Workflow)

1. **需求规划 (Plan)**:
   - Planner-Agent 生成任务描述与验收契约。
   
2. **开发实现 (Generate)**:
   - Generator-Agent 在隔离环境中执行开发。
   - 完成构建后，发布信号进入下一阶段。

3. **黑盒验收与反馈环 (Evaluate & Feedback Loop)**:
   - Evaluator-Agent 执行 `run.sh` 验收逻辑。
   - **反馈逻辑**:
     - **Pass**: 提交 Artifacts (截图/日志)。
     - **Fail**: 直接向 Generator-Agent 反馈 Test-Fail-Report，由 Generator 自动触发修复迭代。

4. **最终交付 (CTO Delivery)**:
   - Main Agent 核实所有 Artifacts 证据链。
   - 确认无误后向用户进行功能交付。

## 3. 研发原则 (Strict Principles)
- **Code is Law**: 一切自动化，拒绝人工介入。
- **物理断言**: 不验证 UI 截图或 curl 返回值，不准交付。
- **职责分离**: CTO 负责指挥，Subagent 负责执行。
- **严禁越权**: 任何高危 Shell 操作均由 Subagent 完成并保留审计日志。
