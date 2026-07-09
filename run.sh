#!/bin/bash
# ---------------------------------------------------------
# OPC Harness Engine (三层架构驱动器)
# ---------------------------------------------------------
set -eo pipefail

WORK_DIR=$(pwd)
# 修复脚本路径定位，允许在任意目录下运行该脚本
HARNESS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SANDBOX_DIR="$HARNESS_DIR/execution/.sandbox"
LOG_DIR="$HARNESS_DIR/feedback/logs"
REPORT_DIR="$HARNESS_DIR/feedback/reports"
LOG_FILE="$LOG_DIR/latest.log"

mkdir -p "$LOG_DIR" "$REPORT_DIR"

exec > >(tee -i "$LOG_FILE") 2>&1

echo "[Engine] 🚀 启动 OPC Harness..."

# 清理钩子
cleanup() {
    echo "[Execution] 🧹 销毁沙箱..."
    rm -rf "$SANDBOX_DIR"
}
trap cleanup EXIT

# ==========================================
# 1. 约束与流程层 (Constraints & Process)
# ==========================================
echo "[Constraints] 🛡️ 正在进行前置约束校验..."
if [ -d "$HARNESS_DIR/constraints" ] && [ "$(ls -A $HARNESS_DIR/constraints 2>/dev/null)" ]; then
    for hook in "$HARNESS_DIR/constraints/"*; do
        if [ -x "$hook" ]; then
            echo "  -> 执行约束检查: $(basename "$hook")"
            "$hook"
        fi
    done
else
    echo "  [INFO] 无具体的约束脚本，跳过。"
fi
echo "  [PASS] 约束规则检查通过。"

# ==========================================
# 2. 反馈与运行层 (Execution)
# ==========================================
echo "[Execution] 📦 初始化隔离沙箱: $SANDBOX_DIR"
rm -rf "$SANDBOX_DIR" && mkdir -p "$SANDBOX_DIR"

echo "[Execution] 💉 注入 Mock 数据与环境变量..."
# 此处可加载 /mocks 中的数据

echo "[Execution] ⚙️ 运行核心逻辑与测试用例..."
if [ -d "$HARNESS_DIR/tests" ] && [ "$(ls -A $HARNESS_DIR/tests 2>/dev/null)" ]; then
    for test_script in "$HARNESS_DIR/tests/"*; do
        if [ -x "$test_script" ]; then
            echo "  -> 执行测试: $(basename "$test_script")"
            "$test_script"
        fi
    done
else
    echo "  [INFO] 未发现可执行测试，跳过。"
fi

# ==========================================
# 3. 反馈层 (Feedback)
# ==========================================
echo "[Feedback] 📊 收集运行指标与日志..."
# 生成结构化报告
REPORT_FILE="$REPORT_DIR/$(date +%Y%md%H%M%S)_report.json"
echo '{"status": "success", "timestamp": "'$(date -Iseconds)'"}' > "$REPORT_FILE"
# 同时更新 latest
cp "$REPORT_FILE" "$REPORT_DIR/latest.json"

echo "[Engine] ✅ Harness 运行循环完成！详情查看 feedback/reports"
