# Audio to Text - Local Speech Recognition App

English | [简体中文](./README.md)

<p align="center">
  <img src="https://img.shields.io/badge/platform-macOS-lightgrey.svg" alt="Platform">
  <img src="https://img.shields.io/badge/chip-M4%20%7C%20M3%20%7C%20M2%20%7C%20M1-orange.svg" alt="Chip">
  <img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License">
  <img src="https://img.shields.io/badge/whisper-small.en-green.svg" alt="Model">
</p>

<p align="center">
  High-performance local audio transcription app for Mac M-series chips
  <br>
  English, Chinese & Mixed | Metal Acceleration | Markdown Editing | Local Translation
</p>

---

## ✨ Features

### Core Functionality

- 🚀 **High-Performance Transcription**
  - Based on whisper.cpp with full M4 Metal GPU acceleration
  - Transcription speed up to 18-27x real-time
  - Support for WAV, MP3, M4A, OGG, FLAC, and other formats

- 🌍 **Multi-Language Support**
  - English-optimized mode (using small.en model)
  - Mixed Chinese-English recognition (using small multilingual model)
  - Support for 99 languages
  - Good support for technical terminology

- 📝 **Smart Segmentation & Editing**
  - Automatic intelligent sentence and paragraph segmentation (supports Chinese & English punctuation)
  - Markdown format rendering and editing
  - Real-time editing to adjust line breaks and formatting
  - Support for Markdown syntax (headings, lists, emphasis, etc.)

- 🔄 **Local Translation**
  - Based on Qwen2.5-3B local translation model
  - Smart language detection with automatic translation
  - Paragraph-level translation toggle
  - Chinese-English bidirectional translation

- 🎨 **Modern Interface**
  - Beautiful gradient design
  - Drag-and-drop file upload
  - Real-time transcription progress display
  - Dual view modes (Markdown / Plain text)
  - Real-time service status monitoring

- 🔒 **Privacy First**
  - All data processed locally
  - No cloud uploads
  - Completely offline operation (models need to be downloaded first)

---

## 🚀 Quick Start

### System Requirements

- macOS Sonoma (14.0) or higher
- Mac M1 / M2 / M3 / M4 chip
- At least 16GB RAM (recommended)
- Approximately 3GB free disk space (for models)

### One-Click Installation

```bash
# 1. Clone the repository
git clone https://github.com/jessiex1998/audio-to-text-macbookM4.git
cd audio-to-text-macbookM4

# 2. Run installation script (auto-installs all dependencies)
./install.sh

# 3. Launch the app
./quick_start.sh
```

### Manual Installation

If automatic installation fails, please refer to the [Detailed Installation Guide (SETUP.md)](./SETUP.md)

---

## 💡 Usage

### Basic Transcription

1. Launch the app: `./quick_start.sh`
2. Drag or select audio files
3. Select language (English / 中文 / Auto)
4. Click "Start Transcription"
5. View results

### Markdown Editing

1. After transcription is complete, click the "Edit" button
2. Adjust content and formatting in the text box
3. Use Markdown syntax to add headings, lists, etc.
4. Click "Save" to apply changes

For detailed instructions, see [Markdown Editing Guide (MARKDOWN_GUIDE.md)](./MARKDOWN_GUIDE.md)

### Using Translation

1. Switch to "Plain Text" mode
2. Click "Show Translation"
3. Wait for translation to complete
4. Click again to hide translation

---

## 📊 Performance Benchmarks

### Transcription Speed (M4 Mac, Metal Acceleration)

| Model | Real-time Factor | 1-hour Audio | Memory Usage |
|-------|------------------|--------------|--------------|
| tiny.en | ~27x | 2-3 min | ~500MB |
| small.en | ~18x | 3-4 min | ~1GB |
| medium.en | ~8x | 7-8 min | ~2.5GB |

### Recommended Configuration (16GB M4 Mac)

| Use Case | Recommended Model | Notes |
|----------|-------------------|-------|
| English transcription | small.en | Fast speed, high accuracy |
| Mixed Chinese-English | small | Multi-language support |
| High accuracy needs | medium.en | Highest accuracy |

---

## 🛠️ Technical Architecture

### Frontend
- Pure HTML + CSS + JavaScript (no framework dependencies)
- Marked.js (Markdown rendering)
- Modern CSS Grid / Flexbox layout

### Backend Services
- **whisper.cpp** - C++ implementation of OpenAI Whisper
  - Metal acceleration support
  - HTTP server mode
  - Multi-language model support

- **Ollama + Qwen2.5-3B** - Local translation service
  - Lightweight (6GB memory)
  - Optimized for Chinese-English translation
  - REST API interface

---

## 📁 Project Structure

```
audio-to-text/
├── index.html              # Main application file
├── README.md               # Chinese documentation
├── README_EN.md            # English documentation
├── SETUP.md                # Detailed installation guide
├── QUICKSTART.md           # Quick start guide
├── MARKDOWN_GUIDE.md       # Markdown editing guide
├── LICENSE                 # MIT License
├── .gitignore              # Git ignore config
│
├── quick_start.sh          # Quick start script
├── start_services.sh       # Service start script
├── stop_services.sh        # Service stop script
├── install.sh              # Auto installation script
│
└── whisper.cpp/            # whisper.cpp repository (needs download)
    ├── build/              # Build artifacts
    ├── models/             # Model files
    └── ...
```

---

## 🤝 Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](./CONTRIBUTING.md) for details.

### How to Contribute

1. Fork this repository
2. Create a feature branch: `git checkout -b feature/AmazingFeature`
3. Commit your changes: `git commit -m 'Add some AmazingFeature'`
4. Push to the branch: `git push origin feature/AmazingFeature`
5. Submit a Pull Request

### Development Guidelines

- Keep code clean with clear comments
- Follow existing code style
- Test new features before submitting
- Update relevant documentation

---

## 🗺️ Roadmap

### Phase 1 (Completed) ✅
- [x] Basic audio transcription
- [x] Multi-language support
- [x] Smart segmentation
- [x] Markdown rendering and editing
- [x] Local translation
- [x] Batch processing

### Phase 2 (Planned)
- [ ] Speaker diarization (based on pyannote.audio)
- [ ] Real-time speech transcription
- [ ] Timestamp and subtitle export (SRT, VTT)
- [ ] Keyword extraction and summarization
- [ ] Audio noise reduction and enhancement

### Phase 3 (Future)
- [ ] Multi-platform support (Windows, Linux)
- [ ] Browser extension version
- [ ] Mobile adaptation
- [ ] Cloud sync feature (optional)

---

## ❓ FAQ

### Q: Which Mac chips are supported?
A: All Apple Silicon chips (M1, M2, M3, M4 and their Pro/Max/Ultra variants)

### Q: Why is transcription slow?
A: Check if Metal acceleration is enabled (compile with `WHISPER_METAL=1`). First run loads the model, subsequent runs will be faster.

### Q: Can it recognize Chinese?
A: Yes. Use the `small` multilingual model, which supports Chinese, English, and mixed Chinese-English.

### Q: How is the translation quality?
A: Uses the Qwen2.5-3B model, with good Chinese-English translation quality, though not as good as professional translation software.

### Q: How is data privacy ensured?
A: All processing is done locally, no data is uploaded to the cloud.

For more questions, please check [Issues](https://github.com/jessiex1998/audio-to-text-macbookM4/issues)

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details

---

## 🙏 Acknowledgments

This project is built upon the following excellent open-source projects:

- [whisper.cpp](https://github.com/ggml-org/whisper.cpp) - High-performance Whisper implementation
- [Ollama](https://ollama.ai/) - Local LLM runtime environment
- [Qwen2.5](https://qwenlm.github.io/) - Excellent multilingual translation model
- [OpenAI Whisper](https://github.com/openai/whisper) - Powerful speech recognition model
- [Marked.js](https://marked.js.org/) - Markdown parsing library

---

## 📮 Contact

- GitHub Issues: [Submit an Issue](https://github.com/jessiex1998/audio-to-text-macbookM4/issues)
- Email: [Your Email]

---

## ⭐ Star History

If this project helps you, please give it a Star ⭐️!

[![Star History Chart](https://api.star-history.com/svg?repos=jessiex1998/audio-to-text-macbookM4&type=Date)](https://star-history.com/#jessiex1998/audio-to-text-macbookM4&Date)

---

<p align="center">Made with ❤️ by <a href="https://github.com/jessiex1998">Jessie X</a></p>
