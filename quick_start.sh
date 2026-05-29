#!/bin/bash

# 快速启动脚本 - 一键启动应用

cd "$(dirname "$0")"

echo "🚀 启动 Audio to Text..."

# 启动服务
./start_services.sh

# 等待服务完全启动
sleep 2

# 打开应用
open index.html

echo ""
echo "✅ 应用已启动！"
echo "💡 关闭应用时运行: ./stop_services.sh"
