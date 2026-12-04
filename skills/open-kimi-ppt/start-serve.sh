#!/bin/bash
# open-kimi-ppt serve 启动脚本（Docker 环境）
# 用法: ./start-serve.sh [port]

PORT=${1:-55173}
SKILL_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

echo "=========================================="
echo "  Open Kimi PPT 编辑器 (Docker 环境)"
echo "=========================================="
echo ""
echo "容器 IP: $(hostname -I | awk '{print $1}')"
echo "监听端口: $PORT"
echo ""
echo "【外部访问方式】"
echo "  1. 在本地终端执行:"
echo "     ssh -L ${PORT}:$(hostname -I | awk '{print $1}'):${PORT} user@宿主机IP"
echo ""
echo "  2. 在本地浏览器打开:"
echo "     http://127.0.0.1:${PORT}/"
echo ""
echo "=========================================="
echo ""

# 启动 serve
node "$SKILL_DIR/bin/open-kimi-ppt-skill.js" serve --port "$PORT"
