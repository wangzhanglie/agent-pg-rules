# SPEC: Sprint 2 - 法务合同 AI 自动化诊断模块 (API 层)

## 1. 产品目标 (Objective)
实现“行政管家”模块的核心引擎：接收合同文本，自动调用 AI 逻辑进行风险扫描，并返回结构化的风险报告。

## 2. 接口设计
- **Route**: `POST /api/contract-scan`
- **Input**: `{ "text": "合同内容文本..." }`
- **Output**: 
  ```json
  {
    "status": "success",
    "riskLevel": "HIGH",
    "risks": [
      { "clause": "发现的具体条款", "suggestion": "修改建议" }
    ]
  }
  ```

## 3. 约束 (Constraints)
- 在 MVP 阶段，采用模拟 LLM 的正则/关键词匹配逻辑（如检测到“违约金 50%”即触发高风险），跑通从 API 到返回结构化数据的闭环。后续无缝替换为 Vercel AI SDK 调用真实的 LLM。