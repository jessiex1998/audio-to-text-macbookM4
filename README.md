# Audio to Text - 本地音频转文字应用

[English](./README_EN.md) | 简体中文

<p align="center">
  <img src="https://img.shields.io/badge/platform-macOS-lightgrey.svg" alt="Platform">
  <img src="https://img.shields.io/badge/chip-M4%20%7C%20M3%20%7C%20M2%20%7C%20M1-orange.svg" alt="Chip">
  <img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License">
  <img src="https://img.shields.io/badge/whisper-small.en-green.svg" alt="Model">
</p>

<p align="center">
  基于 Mac M 系列芯片的高性能本地音频转文字单页应用
  <br>
  支持纯英文、中英夹杂及纯中文 | Metal 加速 | Markdown 编辑 | 本地翻译
</p>

---

## ✨ 特性

### 核心功能

- 🚀 **高性能转录**
  - 基于 whisper.cpp，充分利用 M4 Metal GPU 加速
  - 转录速度可达实时的 18-27 倍
  - 支持 WAV, MP3, M4A, OGG, FLAC 等多种音频格式

- 🌍 **多语言支持**
  - 纯英文优化模式（使用 small.en 模型）
  - 中英文混合识别（使用 small 多语言模型）
  - 支持 99 种语言
  - 对专业名词有良好支持

- 📝 **智能分段与编辑**
  - 自动智能分句分段（支持中英文标点）
  - Markdown 格式渲染和编辑
  - 实时编辑调整换行和格式
  - 支持 Markdown 语法（标题、列表、强调等）

- 🔄 **本地翻译**
  - 基于 Qwen2.5-3B 本地翻译模型
  - 智能检测语言，自动翻译
  - 段落级别的翻译显示/隐藏
  - 中英互译

- 🎨 **现代化界面**
  - 美观的渐变色设计
  - 拖拽上传文件
  - 实时显示转录进度
  - 双视图模式（Markdown / 纯文本）
  - 服务状态实时监控

- 🔒 **隐私优先**
  - 所有数据在本地处理
  - 不上传到云端
  - 完全离线运行（需预先下载模型）

---

## 📸 界面预览

```
┌─────────────────────────────────────────────────────────────┐
│  Audio to Text                                    [设置]     │
│  基于本地 M4 芯片的音频转文字应用                              │
├─────────────────────────────────────────────────────────────┤
│  🟢 Whisper 服务    🟢 翻译服务                               │
├─────────────────────────────────────────────────────────────┤
│                                                               │
│             🎵                                                │
│         上传音频文件                                           │
│  支持 WAV, MP3, M4A, OGG, FLAC 格式                          │
│  可拖拽文件到此处，或点击选择文件                               │
│                                                               │
│            [选择文件]                                          │
│                                                               │
├─────────────────────────────────────────────────────────────┤
│  转录结果                                                      │
│                                                               │
│  📄 example.mp3                [编辑] [翻译] [复制] [导出]     │
│  ┌───────────────────────────────────────────────────────┐  │
│  │ [Markdown] [纯文本]                                    │  │
│  │                                                         │  │
│  │ ## Meeting Notes                                       │  │
│  │                                                         │  │
│  │ Today's discussion covered the following topics...     │  │
│  │                                                         │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

---

## 🚀 快速开始

### 系统要求

- macOS Sonoma (14.0) 或更高版本
- Mac M1 / M2 / M3 / M4 芯片
- 至少 16GB 内存（推荐）
- 约 3GB 可用磁盘空间（用于模型）

### 一键安装

```bash
# 1. 克隆仓库
git clone https://github.com/jessiex1998/audio-to-text-macbookM4.git
cd audio-to-text-macbookM4

# 2. 运行安装脚本（自动安装所有依赖）
./install.sh

# 3. 启动应用
./quick_start.sh
```

### 手动安装

如果自动安装失败，请参考 [详细安装指南 (SETUP.md)](./SETUP.md)

---

## 💡 使用方法

### 基础转录

1. 启动应用：`./quick_start.sh`
2. 拖拽或选择音频文件
3. 选择语言（English / 中文 / Auto）
4. 点击"开始转录"
5. 查看结果

### Markdown 编辑

1. 转录完成后，点击"编辑"按钮
2. 在文本框中调整内容和格式
3. 使用 Markdown 语法添加标题、列表等
4. 点击"保存"应用更改

详细说明请参考 [Markdown 编辑指南 (MARKDOWN_GUIDE.md)](./MARKDOWN_GUIDE.md)

### 使用翻译

1. 切换到"纯文本"模式
2. 点击"显示翻译"
3. 等待翻译完成
4. 再次点击可隐藏翻译

---

## 📊 性能基准

### 转录速度（M4 Mac，Metal 加速）

| 模型 | 实时倍数 | 1小时音频 | 内存占用 |
|------|----------|-----------|---------|
| tiny.en | ~27x | 2-3 分钟 | ~500MB |
| small.en | ~18x | 3-4 分钟 | ~1GB |
| medium.en | ~8x | 7-8 分钟 | ~2.5GB |

### 推荐配置（16GB M4 Mac）

| 用途 | 推荐模型 | 说明 |
|------|----------|------|
| 纯英文转录 | small.en | 速度快，准确度高 |
| 中英文混合 | small | 支持多语言 |
| 高精度需求 | medium.en | 准确度最高 |

---

## 🛠️ 技术架构

### 前端
- 纯 HTML + CSS + JavaScript（无框架依赖）
- Marked.js（Markdown 渲染）
- 现代化 CSS Grid / Flexbox 布局

### 后端服务
- **whisper.cpp** - OpenAI Whisper 的 C++ 实现
  - Metal 加速支持
  - HTTP 服务器模式
  - 多语言模型支持

- **Ollama + Qwen2.5-3B** - 本地翻译服务
  - 轻量级（6GB 内存）
  - 中英文翻译优化
  - REST API 接口

---

## 📁 项目结构

```
audio-to-text/
├── index.html              # 主应用文件
├── README.md               # 中文说明文档
├── README_EN.md            # 英文说明文档
├── SETUP.md                # 详细安装指南
├── QUICKSTART.md           # 快速开始指南
├── MARKDOWN_GUIDE.md       # Markdown 编辑指南
├── LICENSE                 # MIT 许可证
├── .gitignore              # Git 忽略配置
│
├── quick_start.sh          # 快速启动脚本
├── start_services.sh       # 服务启动脚本
├── stop_services.sh        # 服务停止脚本
├── install.sh              # 自动安装脚本
│
└── whisper.cpp/            # whisper.cpp 仓库（需下载）
    ├── build/              # 编译产物
    ├── models/             # 模型文件
    └── ...
```

---

## 🤝 贡献指南

欢迎贡献代码！请查看 [CONTRIBUTING.md](./CONTRIBUTING.md) 了解详情。

### 贡献方式

1. Fork 本仓库
2. 创建功能分支：`git checkout -b feature/AmazingFeature`
3. 提交更改：`git commit -m 'Add some AmazingFeature'`
4. 推送到分支：`git push origin feature/AmazingFeature`
5. 提交 Pull Request

### 开发建议

- 保持代码简洁，注释清晰
- 遵循现有代码风格
- 测试新功能后再提交
- 更新相关文档

---

## 🗺️ 路线图

### 第一期（已完成）✅
- [x] 基础音频转文字
- [x] 多语言支持
- [x] 智能分段
- [x] Markdown 渲染和编辑
- [x] 本地翻译
- [x] 批量处理

### 第二期（规划中）
- [ ] 说话人分离（基于 pyannote.audio）
- [ ] 实时语音转录
- [ ] 时间戳和字幕导出（SRT, VTT）
- [ ] 关键词提取和摘要
- [ ] 音频降噪和增强

### 第三期（未来）
- [ ] 多平台支持（Windows, Linux）
- [ ] 浏览器扩展版本
- [ ] 移动端适配
- [ ] 云同步功能（可选）

---

## ❓ 常见问题

### Q: 支持哪些 Mac 芯片？
A: 支持所有 Apple Silicon 芯片（M1, M2, M3, M4 及其 Pro/Max/Ultra 变体）

### Q: 为什么转录速度慢？
A: 检查是否使用了 Metal 加速（编译时需要 `WHISPER_METAL=1`）。首次运行会加载模型，后续会更快。

### Q: 可以识别中文吗？
A: 可以。使用 `small` 多语言模型，支持中文、英文及中英混合。

### Q: 翻译质量如何？
A: 使用 Qwen2.5-3B 模型，中英文翻译质量较好，但不如专业翻译软件。

### Q: 数据隐私如何保证？
A: 所有处理均在本地完成，不上传任何数据到云端。

更多问题请查看 [Issues](https://github.com/jessiex1998/audio-to-text-macbookM4/issues)

---

## 📄 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

---

## 🙏 致谢

本项目基于以下优秀的开源项目：

- [whisper.cpp](https://github.com/ggml-org/whisper.cpp) - 高性能 Whisper 实现
- [Ollama](https://ollama.ai/) - 本地 LLM 运行环境
- [Qwen2.5](https://qwenlm.github.io/) - 优秀的多语言翻译模型
- [OpenAI Whisper](https://github.com/openai/whisper) - 强大的语音识别模型
- [Marked.js](https://marked.js.org/) - Markdown 解析库

---

## 📮 联系方式

- GitHub Issues: [提交问题](https://github.com/jessiex1998/audio-to-text-macbookM4/issues)
- Email: [Your Email]

---

## ⭐ Star 历史

如果这个项目对你有帮助，请给个 Star ⭐️！

[![Star History Chart](https://api.star-history.com/svg?repos=jessiex1998/audio-to-text-macbookM4&type=Date)](https://star-history.com/#jessiex1998/audio-to-text-macbookM4&Date)

---

<p align="center">Made with ❤️ by <a href="https://github.com/jessiex1998">Jessie X</a></p>
