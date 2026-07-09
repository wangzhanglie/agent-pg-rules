# Sprint 2 验收契约 (Contract)

**Sprint 目标**: 完成法务合同风险扫描 API 开发，打通文本解析与风险识别引擎。
**对应 Spec**: `harness/process/artifacts/SPEC_Sprint2_Legal.md`

## 验收标准 (Definition of Done)
1. **API 可用性**:
   - [ ] 能够接受 POST 请求并正确解析 JSON payload。
2. **风险识别逻辑**:
   - [ ] 当输入包含“违约金 50%”等极端霸王条款时，API 必须返回 `riskLevel: "HIGH"`，并提取出对应的条款。
   - [ ] 当输入普通文本时，返回无严重风险。
3. **黑盒验收**:
   - [ ] 发送真实 `curl` 请求到 `http://localhost:3000/api/contract-scan`，检查 HTTP Status 200 及返回结构。

**Generator 签字**: 技术宅
**Evaluator 结论**: [PASS] `curl` 黑盒验收测试通过，API 能够精准捕捉“违约金 50%”及“最终解释权”等霸王条款并返回标准的 JSON 诊断报告。