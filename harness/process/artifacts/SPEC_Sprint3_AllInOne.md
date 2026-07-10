# SPEC: Sprint 3 - 财税、营销、决策三大管家核心引擎并发落地

## 1. 产品目标 (Objective)
一次性交付老板初始需求中的剩余版图，彻底打通 Volo 系统的全量主动判断引擎。系统需要通过 API 接收外围数据，并据此给出“主动解决方案”而非被动回答。

## 2. 模块定义与接口规范

### 2.1 财税管家 (财务与税务自动化)
- **目标**: 自动测算是否达到纳税阈值并生成报表。
- **Route**: `POST /api/finance-report`
- **Input**: `{ "transactions": [{ "amount": number, "type": "income"|"expense" }] }`
- **Output**: 包含月度总览、是否触发纳税红线（如月收入超 10 万）、节税建议。

### 2.2 营销管家 (效果追踪与一键优化)
- **目标**: 智能追踪营销结果，转化率低时自动给方案。
- **Route**: `POST /api/marketing-track`
- **Input**: `{ "campaignId": string, "views": number, "clicks": number }`
- **Output**: 计算 CTR，若 < 2% 则判断为“需优化”，并返回新的钩子（Hook）方案。

### 2.3 决策管家 (公司注册与合规)
- **目标**: 根据业务现状判断是否该注册实体公司。
- **Route**: `POST /api/company-eval`
- **Input**: `{ "monthlyRevenue": number, "needInvoices": boolean, "teamSize": number }`
- **Output**: 是否建议注册公司、建议的公司类型（个体户/有限责任公司）、预估维护成本。

## 3. 约束 (Constraints)
- 三个 API 必须遵循统一的 JSON Response 格式。
- API 响应中必须带有明确的 `proactiveAction` 字段，以便前端 Event Bus 抓取并渲染卡片。