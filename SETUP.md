# Audio to Text 应用设置指南

本指南将帮助你在 Mac M4 上设置音频转文字和翻译服务。

## 系统要求

- Mac M4 芯片
- 16GB 内存
- macOS Sonoma 或更高版本
- Homebrew 包管理器

---

## 第一步：安装 whisper.cpp

### 1. 安装依赖

```bash
# 安装 Homebrew（如果尚未安装）
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### 2. 克隆并编译 whisper.cpp

```bash
# 克隆仓库
git clone https://github.com/ggml-org/whisper.cpp.git
cd whisper.cpp

# 使用 Metal 加速编译（针对 M4 优化）
make clean
WHISPER_METAL=1 make -j

# 验证编译成功
./main --help
```

### 3. 下载模型

根据你的需求选择合适的模型：

**推荐模型（根据需求选择）：**

```bash
# 方案1：纯英文，最快（推荐用于你的主要需求）
bash models/download-ggml-model.sh small.en

# 方案2：支持中英文混合（课堂讨论可能需要）
bash models/download-ggml-model.sh small

# 方案3：更高精度（如果 small 不够准确）
bash models/download-ggml-model.sh medium.en
```

**模型对比：**
- `tiny.en` (~75MB) - 最快，适合简单英文
- `small.en` (~466MB) - **推荐**，速度和准确度平衡，纯英文
- `small` (~466MB) - 支持99种语言，包括中英文
- `medium.en` (~1.5GB) - 更高准确度，纯英文
- `medium` (~1.5GB) - 最高准确度，多语言

### 4. 启动 whisper.cpp HTTP 服务

```bash
# 启动服务器（使用 small.en 模型，Metal 加速）
./server -m models/ggml-small.en.bin --port 8080 --host 127.0.0.1

# 如果使用多语言模型
./server -m models/ggml-small.bin --port 8080 --host 127.0.0.1

# 后台运行
nohup ./server -m models/ggml-small.en.bin --port 8080 --host 127.0.0.1 > whisper.log 2>&1 &
```

**服务会运行在:** `http://127.0.0.1:8080`

---

## 第二步：安装翻译服务（可选）

翻译功能需要本地运行一个轻量级翻译模型。

### 方案A：使用 Ollama + Qwen2.5-3B（推荐）

```bash
# 1. 安装 Ollama
brew install ollama

# 2. 启动 Ollama 服务
ollama serve

# 3. 在新终端中下载模型
ollama pull qwen2.5:3b

# 4. 测试翻译
ollama run qwen2.5:3b
# 输入: Translate to Chinese: Hello world
# 应该输出中文翻译
```

**Ollama API 地址:** `http://127.0.0.1:11434`

### 方案B：使用 LM Studio（图形界面）

1. 下载 [LM Studio](https://lmstudio.ai/)
2. 搜索并下载 `Qwen2.5-3B-Instruct`
3. 启动本地服务器（端口：1234）
4. 在应用中配置翻译服务地址为 `http://127.0.0.1:1234`

---

## 第三步：启动应用

### 1. 确保服务运行

检查 whisper.cpp 服务：
```bash
curl http://127.0.0.1:8080/health
```

检查翻译服务（Ollama）：
```bash
curl http://127.0.0.1:11434/api/version
```

### 2. 打开应用

```bash
# 在浏览器中打开
open index.html
```

或直接双击 `index.html` 文件。

---

## 使用指南

### 基础功能

1. **上传音频文件**：点击"选择音频文件"或拖拽文件到页面
2. **开始转录**：点击"开始转录"按钮
3. **查看结果**：转录完成后文本会显示在下方
4. **导出文本**：点击"导出 TXT"按钮保存结果

### 翻译功能

1. 转录完成后，点击"显示翻译"按钮
2. 每个段落下方会显示对应的翻译
3. 再次点击可隐藏翻译

### 批量处理

- 支持一次上传多个音频文件
- 文件会按顺序处理
- 每个文件的结果会分别显示

---

## 性能优化建议

### M4 芯片优化

1. **Metal 加速**：确保编译时使用了 `WHISPER_METAL=1`
2. **线程数**：whisper.cpp 会自动使用最优线程数
3. **模型选择**：
   - 主要需求（英文转录）：使用 `small.en`
   - 偶尔中文：使用 `small`
   - 追求速度：使用 `tiny.en`

### 内存使用

- `small` 模型：~1GB 内存
- `medium` 模型：~2.5GB 内存
- Qwen2.5-3B 翻译：~6GB 内存
- **总计**：16GB 内存足够运行

---

## 故障排除

### whisper.cpp 服务无法启动

```bash
# 检查端口是否被占用
lsof -i :8080

# 尝试不同端口
./server -m models/ggml-small.en.bin --port 8081 --host 127.0.0.1
```

### Metal 加速不工作

```bash
# 重新编译
make clean
WHISPER_METAL=1 make -j

# 检查 Metal 是否可用
system_profiler SPDisplaysDataType | grep Metal
```

### 翻译服务连接失败

```bash
# 检查 Ollama 是否运行
ps aux | grep ollama

# 重启 Ollama
brew services restart ollama
```

---

## 进阶功能（未来可扩展）

### 说话人分离

需要安装 pyannote.audio：

```bash
# 创建 Python 虚拟环境
python3 -m venv venv
source venv/bin/activate

# 安装 pyannote.audio
pip install pyannote.audio

# 运行说话人分离服务（需要单独实现）
# 这部分可以作为第二期功能添加
```

---

## 常用命令速查

```bash
# 启动 whisper.cpp（前台）
cd whisper.cpp
./server -m models/ggml-small.en.bin --port 8080

# 启动 whisper.cpp（后台）
nohup ./server -m models/ggml-small.en.bin --port 8080 > whisper.log 2>&1 &

# 启动 Ollama
ollama serve

# 停止后台服务
pkill -f "whisper.cpp/server"
pkill -f "ollama"

# 查看日志
tail -f whisper.cpp/whisper.log
```

---

## 推荐工作流

### 日常使用

1. 开机后启动服务（可设置开机自启）：
   ```bash
   # 创建启动脚本
   echo '#!/bin/bash
   cd ~/whisper.cpp
   ./server -m models/ggml-small.en.bin --port 8080 &
   ollama serve &
   ' > ~/start_audio_services.sh

   chmod +x ~/start_audio_services.sh
   ```

2. 双击打开 `index.html`

3. 拖拽音频文件，点击转录

---

## 支持的音频格式

- WAV
- MP3
- M4A
- OGG
- FLAC
- AAC

whisper.cpp 会自动转换格式，无需手动处理。

---

## 更新说明

### 更新 whisper.cpp

```bash
cd whisper.cpp
git pull
WHISPER_METAL=1 make clean && WHISPER_METAL=1 make -j
```

### 更新翻译模型

```bash
ollama pull qwen2.5:3b
```

---

如有问题，请查看：
- whisper.cpp 文档: https://github.com/ggml-org/whisper.cpp
- Ollama 文档: https://ollama.ai/docs
