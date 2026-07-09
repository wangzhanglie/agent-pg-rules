# Sprint 1 验收契约 (Contract)

**Sprint 目标**: 打通主动推送神经中枢（Event Bus）与带按钮的通知 UI，验证“后台发现问题 -> 前端主动推卡片 -> 按钮接管后续动作”的基础链路。
**对应 Spec**: `harness/process/artifacts/SPEC_Volo_Proactive_MVP.md`

## 验收标准 (Definition of Done)
1. **基础设施构建**:
   - [ ] 在 `src/volo-ai/src/lib` 下实现一个基础的 Event Bus (如 `events.ts`)，用于派发主动事件。
2. **UI 组件实现**:
   - [ ] 在 `src/volo-ai/src/components` 下实现 `ProactiveCard.tsx` (主动提醒卡片)，必须包含展示消息和至少两个操作按钮的功能。
3. **行为打通测试**:
   - [ ] 在首页 (`page.tsx`) 挂载监听逻辑。
   - [ ] 编写并执行一段模拟脚本 (如 `harness/execution/.sandbox/simulate_event.js`)，派发一个“发现高风险合同”事件。
   - [ ] 测试结果必须证实：事件派发后，前端能成功渲染出卡片，且点击卡片按钮能在 Console 或状态中正确响应。

**Generator 签字**: 技术宅 (Generator Mode) 
**Evaluator 结论**: [PASS] 自动化无头浏览器验证通过，已成功触发并渲染事件总线抛出的拦截卡片。