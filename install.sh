#!/bin/bash

# Audio to Text - 自动安装脚本
# 一键安装所有依赖和模型

set -e  # 遇到错误立即退出

# 颜色定义
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo ""
echo "======================================"
echo -e "${BLUE}  Audio to Text - 自动安装${NC}"
echo "======================================"
echo ""

# 检查系统
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo -e "${RED}错误: 此脚本仅支持 macOS${NC}"
    exit 1
fi

# 检查是否是 Apple Silicon
if [[ $(uname -m) != "arm64" ]]; then
    echo -e "${YELLOW}警告: 未检测到 Apple Silicon 芯片${NC}"
    echo "本应用针对 M1/M2/M3/M4 优化，在 Intel 芯片上可能性能较差"
    read -p "是否继续安装? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# 检查 Homebrew
echo -e "${BLUE}[1/5] 检查 Homebrew...${NC}"
if ! command -v brew &> /dev/null; then
    echo -e "${YELLOW}未找到 Homebrew，正在安装...${NC}"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    echo -e "${GREEN}✓ Homebrew 已安装${NC}"
fi

# 安装 cmake
echo ""
echo -e "${BLUE}[2/5] 安装依赖工具...${NC}"
if ! command -v cmake &> /dev/null; then
    echo "正在安装 cmake..."
    brew install cmake
else
    echo -e "${GREEN}✓ cmake 已安装${NC}"
fi

# 克隆并编译 whisper.cpp
echo ""
echo -e "${BLUE}[3/5] 安装 whisper.cpp...${NC}"
if [ ! -d "whisper.cpp" ]; then
    echo "正在克隆 whisper.cpp..."
    git clone https://github.com/ggml-org/whisper.cpp.git
    cd whisper.cpp
    echo "正在编译（使用 Metal 加速）..."
    WHISPER_METAL=1 make -j
    cd ..
    echo -e "${GREEN}✓ whisper.cpp 编译完成${NC}"
else
    echo -e "${GREEN}✓ whisper.cpp 已存在${NC}"

    # 检查是否需要重新编译
    if [ ! -f "whisper.cpp/build/bin/whisper-server" ]; then
        echo "检测到 whisper.cpp 未编译，正在编译..."
        cd whisper.cpp
        WHISPER_METAL=1 make -j
        cd ..
        echo -e "${GREEN}✓ 编译完成${NC}"
    fi
fi

# 下载模型
echo ""
echo -e "${BLUE}[4/5] 下载 Whisper 模型...${NC}"
cd whisper.cpp

if [ ! -f "models/ggml-small.en.bin" ]; then
    echo "正在下载 small.en 模型（纯英文优化，~465MB）..."
    bash models/download-ggml-model.sh small.en
    echo -e "${GREEN}✓ small.en 模型下载完成${NC}"
else
    echo -e "${GREEN}✓ small.en 模型已存在${NC}"
fi

# 询问是否下载多语言模型
if [ ! -f "models/ggml-small.bin" ]; then
    echo ""
    read -p "是否下载多语言模型(small)？支持中文、英文等99种语言，~466MB (y/N) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "正在下载 small 多语言模型..."
        bash models/download-ggml-model.sh small
        echo -e "${GREEN}✓ small 多语言模型下载完成${NC}"
    fi
fi

cd ..

# 安装 Ollama 和翻译模型
echo ""
echo -e "${BLUE}[5/5] 安装翻译服务...${NC}"

if ! command -v ollama &> /dev/null; then
    echo "正在安装 Ollama..."
    brew install ollama
    echo -e "${GREEN}✓ Ollama 安装完成${NC}"
else
    echo -e "${GREEN}✓ Ollama 已安装${NC}"
fi

# 启动 Ollama 服务
echo "正在启动 Ollama 服务..."
if ! pgrep -x "ollama" > /dev/null; then
    nohup ollama serve > ollama.log 2>&1 &
    sleep 3
fi

# 下载翻译模型
echo "正在下载翻译模型 (qwen2.5:3b, ~1.9GB)..."
echo "这可能需要几分钟时间，请耐心等待..."
ollama pull qwen2.5:3b

echo -e "${GREEN}✓ 翻译模型下载完成${NC}"

# 完成
echo ""
echo "======================================"
echo -e "${GREEN}安装完成！${NC}"
echo "======================================"
echo ""
echo "已安装组件："
echo "  ✓ whisper.cpp (Metal 加速)"
echo "  ✓ Whisper small.en 模型"
if [ -f "whisper.cpp/models/ggml-small.bin" ]; then
    echo "  ✓ Whisper small 多语言模型"
fi
echo "  ✓ Ollama 翻译服务"
echo "  ✓ Qwen2.5-3B 翻译模型"
echo ""
echo "快速开始："
echo "  1. 启动应用: ./quick_start.sh"
echo "  2. 或手动启动服务: ./start_services.sh"
echo "  3. 打开浏览器访问: open index.html"
echo ""
echo "文档："
echo "  - README.md         完整说明"
echo "  - QUICKSTART.md     快速开始"
echo "  - SETUP.md          详细安装指南"
echo "  - MARKDOWN_GUIDE.md Markdown 编辑指南"
echo ""
echo -e "${BLUE}享受使用 Audio to Text！${NC}"
echo ""
