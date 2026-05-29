# 快速开始指南

如果你是第一次使用，请按照以下步骤操作。

---

## 第一次使用（完整安装）

### 1. 安装 whisper.cpp

```bash
# 在项目目录下执行
git clone https://github.com/ggml-org/whisper.cpp.git
cd whisper.cpp

# 使用 Metal 加速编译（M4 优化）
WHISPER_METAL=1 make -j

# 下载推荐模型（根据需求选择）
bash models/download-ggml-model.sh small.en    # 纯英文（推荐）
# 或
bash models/download-ggml-model.sh small       # 支持中英文

cd ..
```

### 2. 安装 Ollama（翻译服务）

```bash
# 安装 Ollama
brew install ollama

# 启动 Ollama 服务
ollama serve &

# 下载翻译模型
ollama pull qwen2.5:3b
```

---

## 日常使用

### 方法 1：使用脚本（推荐）

```bash
# 启动所有服务
./start_services.sh

# 打开应用
open index.html

# 使用完毕后停止服务
./stop_services.sh
```

### 方法 2：手动启动

```bash
# 启动 whisper.cpp
cd whisper.cpp
./server -m models/ggml-small.en.bin --port 8080 --host 127.0.0.1 &
cd ..

# 启动 Ollama（如果未运行）
ollama serve &

# 打开应用
open index.html
```

---

## 使用应用

1. **上传音频**
   - 拖拽音频文件到页面
   - 或点击"选择文件"按钮

2. **选择语言**
   - English（纯英文）
   - 中文（纯中文）
   - Auto（自动检测）

3. **开始转录**
   - 点击"开始转录"按钮
   - 等待处理完成

4. **查看结果**
   - 转录文本会自动显示
   - 可以复制或导出为 TXT

5. **使用翻译**
   - 点击"显示翻译"查看翻译
   - 再次点击可隐藏翻译

---

## 验证安装

### 检查服务状态

```bash
# 检查 whisper.cpp
curl http://127.0.0.1:8080/

# 检查 Ollama
curl http://127.0.0.1:11434/api/version

# 查看已安装的模型
ollama list
```

### 应用状态指示器

打开应用后，左上角会显示服务状态：
- 绿点 = 服务正常运行
- 红点 = 服务未启动

---

## 常见问题

### Q: 脚本无法执行？

```bash
# 添加执行权限
chmod +x start_services.sh stop_services.sh
```

### Q: 端口被占用？

```bash
# 查看占用端口的进程
lsof -i :8080
lsof -i :11434

# 停止相关进程
./stop_services.sh
```

### Q: 模型下载慢？

whisper.cpp 模型会从 Hugging Face 下载，可能需要科学上网。
或者手动从以下地址下载并放到 `whisper.cpp/models/` 目录：
- https://huggingface.co/ggerganov/whisper.cpp

---

## 推荐工作流

### 纯英文转录（推荐配置）

1. 使用 `small.en` 模型（转录速度快）
2. 选择 "English" 语言
3. 如需翻译成中文，点击"显示翻译"

### 课堂讨论（中英混合）

1. 使用 `small` 多语言模型
2. 选择 "Auto" 自动检测
3. 根据需要开启翻译

---

## 性能参考

### M4 Mac (16GB) 转录速度

- 1 分钟音频 ≈ 3-4 秒（small.en）
- 10 分钟音频 ≈ 30-40 秒
- 1 小时音频 ≈ 3-4 分钟

### 内存使用

- whisper.cpp (small) ≈ 1GB
- Ollama + Qwen2.5-3B ≈ 6GB
- 总计 ≈ 7-8GB

---

## 下一步

- 查看完整文档: [README.md](README.md)
- 详细安装说明: [SETUP.md](SETUP.md)
- 尝试不同的模型以优化性能

---

## 获取帮助

如遇到问题：

1. 查看日志文件
   ```bash
   tail -f whisper.log
   tail -f ollama.log
   ```

2. 检查服务状态
   ```bash
   ps aux | grep whisper
   ps aux | grep ollama
   ```

3. 参考 SETUP.md 的故障排除部分
