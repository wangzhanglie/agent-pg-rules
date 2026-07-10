# OPC Harness Engine

OPC Harness 是一个基于“三层架构”与“Planner-Generator-Evaluator”协作范式的自动化开发与测试脚手架。

## 核心架构原则

1. **Code is Law**: 能用代码固化的流程，绝不写成纯文本规范。
2. **可抛弃性 (Disposable)**: 任何运行时的探针代码或中间产物必须沙箱化隔离。
3. **状态交接结构化**: 避免上下文污染，Agent 流转必须通过结构化 Artifacts 交接。

## 三层架构模型

- **Knowledge (知识层)**: 存放领域知识、设计规范、API定义等（`/knowledge`）。
- **Constraints & Process (约束与流程层)**: 运行前置条件检查、Linting、静态分析（`/constraints`, `/process`）。
- **Feedback & Execution (反馈与执行层)**: 在沙箱中执行核心逻辑与测试用例，并基于行为进行验收，产出结构化反馈（`/execution`, `/feedback`）。

## 多 Agent 协作范式 (PGE)

- **Planner**: 负责高层产品抽象与需求规格扩展（不动代码）。
- **Generator**: 负责 Feature 实现，基于契约工作。
- **Evaluator**: 负责在执行层基于契约进行沙箱验收与黑盒测试，生成反馈。
