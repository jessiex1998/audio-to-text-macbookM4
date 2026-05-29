#!/bin/bash

# Audio to Text - 服务启动脚本
# 用于启动 whisper.cpp 和 Ollama 服务

echo "======================================"
echo "  Audio to Text - 启动服务"
echo "======================================"
echo ""

# 颜色定义
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查 whisper.cpp 是否存在
if [ ! -d "whisper.cpp" ]; then
    echo -e "${RED}错误: 未找到 whisper.cpp 目录${NC}"
    echo "请先按照 SETUP.md 安装 whisper.cpp"
    echo ""
    echo "快速安装命令："
    echo "  git clone https://github.com/ggml-org/whisper.cpp.git"
    echo "  cd whisper.cpp"
    echo "  WHISPER_METAL=1 make -j"
    echo "  bash models/download-ggml-model.sh small.en"
    exit 1
fi

# 检查模型文件
echo "检查 Whisper 模型..."
if [ ! -f "whisper.cpp/models/ggml-small.en.bin" ] && [ ! -f "whisper.cpp/models/ggml-small.bin" ]; then
    echo -e "${YELLOW}警告: 未找到模型文件${NC}"
    echo "请下载模型："
    echo "  cd whisper.cpp"
    echo "  bash models/download-ggml-model.sh small.en"
    echo ""
    read -p "是否继续启动? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# 选择模型
MODEL=""
if [ -f "whisper.cpp/models/ggml-small.en.bin" ]; then
    MODEL="whisper.cpp/models/ggml-small.en.bin"
    echo -e "${GREEN}使用模型: small.en (纯英文优化)${NC}"
elif [ -f "whisper.cpp/models/ggml-small.bin" ]; then
    MODEL="whisper.cpp/models/ggml-small.bin"
    echo -e "${GREEN}使用模型: small (多语言支持)${NC}"
elif [ -f "whisper.cpp/models/ggml-medium.en.bin" ]; then
    MODEL="whisper.cpp/models/ggml-medium.en.bin"
    echo -e "${GREEN}使用模型: medium.en (高精度英文)${NC}"
elif [ -f "whisper.cpp/models/ggml-medium.bin" ]; then
    MODEL="whisper.cpp/models/ggml-medium.bin"
    echo -e "${GREEN}使用模型: medium (高精度多语言)${NC}"
fi

# 检查端口是否被占用
echo ""
echo "检查端口占用..."
if lsof -Pi :8080 -sTCP:LISTEN -t >/dev/null 2>&1; then
    echo -e "${YELLOW}警告: 端口 8080 已被占用${NC}"
    echo "正在尝试关闭占用的进程..."
    pkill -f "whisper.cpp/server"
    sleep 1
fi

# 启动 whisper.cpp 服务
echo ""
echo "启动 Whisper 服务..."
cd whisper.cpp
nohup ./server -m "$MODEL" --port 8080 --host 127.0.0.1 > ../whisper.log 2>&1 &
WHISPER_PID=$!
cd ..

# 等待服务启动
sleep 2

# 检查服务是否成功启动
if ps -p $WHISPER_PID > /dev/null 2>&1; then
    echo -e "${GREEN}✓ Whisper 服务已启动 (PID: $WHISPER_PID)${NC}"
    echo "  访问地址: http://127.0.0.1:8080"
else
    echo -e "${RED}✗ Whisper 服务启动失败${NC}"
    echo "  查看日志: tail -f whisper.log"
fi

# 检查 Ollama 是否安装
echo ""
echo "检查 Ollama 翻译服务..."
if ! command -v ollama &> /dev/null; then
    echo -e "${YELLOW}警告: Ollama 未安装${NC}"
    echo "翻译功能将不可用"
    echo ""
    echo "安装命令："
    echo "  brew install ollama"
    echo "  ollama serve &"
    echo "  ollama pull qwen2.5:3b"
else
    # 检查 Ollama 是否运行
    if ! pgrep -x "ollama" > /dev/null 2>&1; then
        echo "启动 Ollama 服务..."
        nohup ollama serve > ollama.log 2>&1 &
        sleep 2
    fi

    if pgrep -x "ollama" > /dev/null 2>&1; then
        echo -e "${GREEN}✓ Ollama 服务运行中${NC}"
        echo "  访问地址: http://127.0.0.1:11434"

        # 检查模型是否下载
        if ollama list | grep -q "qwen2.5:3b"; then
            echo -e "${GREEN}✓ 翻译模型已就绪 (qwen2.5:3b)${NC}"
        else
            echo -e "${YELLOW}警告: 翻译模型未下载${NC}"
            echo "下载命令: ollama pull qwen2.5:3b"
        fi
    else
        echo -e "${RED}✗ Ollama 服务启动失败${NC}"
    fi
fi

# 保存 PID
echo $WHISPER_PID > .whisper.pid

echo ""
echo "======================================"
echo -e "${GREEN}服务启动完成！${NC}"
echo "======================================"
echo ""
echo "接下来的步骤："
echo "  1. 打开应用: open index.html"
echo "  2. 上传音频文件开始转录"
echo ""
echo "管理命令："
echo "  查看日志: tail -f whisper.log"
echo "  停止服务: ./stop_services.sh"
echo ""
