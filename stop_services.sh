#!/bin/bash

# Audio to Text - 服务停止脚本
# 用于停止 whisper.cpp 和 Ollama 服务

echo "======================================"
echo "  Audio to Text - 停止服务"
echo "======================================"
echo ""

# 颜色定义
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 停止 whisper.cpp 服务
echo "停止 Whisper 服务..."

# 从 PID 文件读取
if [ -f ".whisper.pid" ]; then
    PID=$(cat .whisper.pid)
    if ps -p $PID > /dev/null 2>&1; then
        kill $PID
        echo -e "${GREEN}✓ Whisper 服务已停止 (PID: $PID)${NC}"
    else
        echo -e "${YELLOW}Whisper 服务未运行${NC}"
    fi
    rm .whisper.pid
else
    # 通过进程名查找
    if pkill -f "whisper.cpp/server"; then
        echo -e "${GREEN}✓ Whisper 服务已停止${NC}"
    else
        echo -e "${YELLOW}Whisper 服务未运行${NC}"
    fi
fi

# 询问是否停止 Ollama
echo ""
read -p "是否停止 Ollama 翻译服务? (y/N) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    if pgrep -x "ollama" > /dev/null 2>&1; then
        pkill -x "ollama"
        echo -e "${GREEN}✓ Ollama 服务已停止${NC}"
    else
        echo -e "${YELLOW}Ollama 服务未运行${NC}"
    fi
else
    echo -e "${GREEN}保持 Ollama 服务运行${NC}"
fi

echo ""
echo "======================================"
echo "服务已停止"
echo "======================================"
echo ""
echo "重新启动服务: ./start_services.sh"
echo ""
