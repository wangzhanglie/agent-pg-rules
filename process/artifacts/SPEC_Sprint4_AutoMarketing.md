# SPEC: Sprint 4 - 全自动营销流水线 (Zero-Input Marketing Autopilot)

## 1. 产品目标 (Objective)
消灭“人肉输入”。营销管家不再等待用户输入曝光量或需求，而是基于系统内沉淀的“产品资产库 (Brand Vault)”，按照定时策略 (Cron) 自动发散创意、生成分镜脚本、调用 AI 视频生成，并推送到社媒。

## 2. 核心架构设计 (The Autopilot Loop)
1. **资产中枢 (Knowledge Vault)**：一次性配置产品属性、卖点、受众画像。之后全自动读取，无需二次输入。
2. **创意引擎 (Script Generator)**：自动读取当天热点/时间，结合产品资产，生成短视频脚本和旁白 (TTS)。
3. **视觉引擎 (Video Generator)**：将脚本转换为 Prompt，调用 AI 视频大模型 (如 Sora/Wan/Kling) 生成视频片段。
4. **分发引擎 (Distribution)**：通过模拟 RPA 或开放平台 API，自动将合成好的视频+文案 Push 到抖音/小红书。

## 3. 验收标准
- 整个流水线由一个后台守护进程 (Daemon) 或 Cron 触发。
- 期间**绝对不需要**人为传递任何 HTTP Request 参数。系统必须自己知道“我在卖什么”、“今天该发什么”。