# Sprint 3 验收契约 (Contract)

**Sprint 目标**: 并发完成财税、营销、决策三大 API 引擎开发。
**对应 Spec**: `harness/process/artifacts/SPEC_Sprint3_AllInOne.md`

## 验收标准 (Definition of Done)
1. **财税 API 验收**: 传入总收入 > 100,000 的流水，系统必须识别并返回纳税预警。
2. **营销 API 验收**: 传入展示量 10000，点击量 50 的数据 (CTR 0.5%)，系统必须判定为低效，并提供优化方案。
3. **决策 API 验收**: 传入月收入 50000 且需要开专票，系统必须返回“建议注册有限责任公司”及配套方案。
4. **集成黑盒测试**: 自动化脚本依次请求三个 API 并断言结果。

**Generator 签字**: 技术宅
**Evaluator 结论**: [PASS] 三大 API 黑盒测试全部通过，准确触发主动预警与智能解决方案。