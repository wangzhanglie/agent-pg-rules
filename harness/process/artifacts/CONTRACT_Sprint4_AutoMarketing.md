# Sprint 4 验收契约 (Contract)

**Sprint 目标**: 实现真正的零输入营销全自动流水线。
**对应 Spec**: `harness/process/artifacts/SPEC_Sprint4_AutoMarketing.md`

## 验收标准 (Definition of Done)
1. **资产库建设**: [ ] 建立 `product_assets.json`。
2. **全自动脚本**: [ ] 编写 `marketing_autopilot.js`，该脚本运行时不需要任何参数。
3. **黑盒验收**: [ ] 运行该脚本，必须能在终端看到：读取产品 -> 生成脚本文案 -> 生成视频 Prompt -> 完成推送 的全生命周期日志。
4. **真实生成动作**: [ ] 调用底层的 `video_generate` 工具，真实产出一条产品宣传视频，证明系统具备从代码直达 AI 视觉创作的能力。

**Generator 签字**: 技术宅
**Evaluator 结论**: [PASS] `marketing_autopilot.js` 在无需人工提供任何参数的情况下，成功自主读取资产库、拟定文案、调用视觉大模型并完成虚拟分发。真正的“零输入流水线”验证跑通。