# 贡献指南 Contributing Guide

[English](#english) | [简体中文](#chinese)

---

<a name="chinese"></a>
## 简体中文

感谢你考虑为 Audio to Text 项目做出贡献！

### 🤝 如何贡献

#### 报告 Bug

1. 在 [Issues](https://github.com/jessiex1998/audio-to-text-macbookM4/issues) 页面搜索是否已有相同问题
2. 如果没有，创建新 Issue 并提供：
   - 详细的问题描述
   - 复现步骤
   - 期望行为
   - 实际行为
   - 系统信息（macOS 版本，芯片型号，内存大小）
   - 错误日志（如果有）

#### 提出新功能

1. 在 Issues 中创建 Feature Request
2. 描述清楚：
   - 功能需求
   - 使用场景
   - 预期效果

#### 提交代码

1. **Fork 项目**
   ```bash
   # 点击 GitHub 页面右上角的 Fork 按钮
   ```

2. **克隆你的 Fork**
   ```bash
   git clone https://github.com/YOUR_USERNAME/audio-to-text-macbookM4.git
   cd audio-to-text-macbookM4
   ```

3. **创建分支**
   ```bash
   git checkout -b feature/your-feature-name
   # 或
   git checkout -b bugfix/your-bug-fix
   ```

4. **进行更改**
   - 保持代码简洁、易读
   - 添加必要的注释
   - 遵循现有代码风格

5. **测试你的更改**
   ```bash
   # 确保应用正常运行
   ./quick_start.sh

   # 测试你的新功能或修复
   ```

6. **提交更改**
   ```bash
   git add .
   git commit -m "feat: 添加新功能描述" # 或 "fix: 修复Bug描述"
   ```

7. **推送到你的 Fork**
   ```bash
   git push origin feature/your-feature-name
   ```

8. **创建 Pull Request**
   - 前往你的 Fork 页面
   - 点击 "New Pull Request"
   - 填写 PR 描述
   - 等待审核

### 📝 代码规范

#### JavaScript

```javascript
// 使用有意义的变量名
const transcriptionResult = await transcribeFile(file);

// 函数注释
/**
 * 转录音频文件
 * @param {File} file - 要转录的音频文件
 * @param {number} index - 文件索引
 * @returns {Promise<void>}
 */
async function transcribeFile(file, index) {
    // 实现...
}

// 使用 async/await 而不是 Promise.then()
// 好的
async function getData() {
    const result = await fetch(url);
    return result.json();
}

// 不推荐
function getData() {
    return fetch(url).then(res => res.json());
}
```

#### HTML/CSS

```html
<!-- 使用语义化的 HTML -->
<article class="result-item">
    <header class="result-header">
        <h2>标题</h2>
    </header>
    <section class="result-content">
        内容
    </section>
</article>

<!-- CSS 类名使用连字符 -->
<div class="transcript-content">
    <div class="paragraph-number">¶ 1</div>
</div>
```

### 🎯 提交信息规范

使用语义化的提交信息：

- `feat: 添加新功能`
- `fix: 修复Bug`
- `docs: 更新文档`
- `style: 代码格式调整（不影响功能）`
- `refactor: 重构代码`
- `perf: 性能优化`
- `test: 添加测试`
- `chore: 构建工具或辅助工具的变动`

示例：
```
feat: 添加说话人分离功能

- 集成 pyannote.audio 库
- 添加说话人分离 UI
- 更新文档

Closes #123
```

### 🧪 测试清单

提交 PR 前请确保：

- [ ] 代码可以正常运行
- [ ] 没有控制台错误
- [ ] UI 显示正常
- [ ] 所有功能按预期工作
- [ ] 更新了相关文档
- [ ] 添加了必要的注释

### 📚 文档贡献

文档同样重要！你可以：

- 修正错别字
- 改进表述
- 添加示例
- 翻译文档
- 补充缺失内容

### 💬 讨论和建议

如果你有想法但不确定如何实现，可以：

1. 在 Issues 中创建讨论
2. 加入我们的讨论群（如果有）
3. 在 Pull Request 中说明你的想法

---

<a name="english"></a>
## English

Thank you for considering contributing to the Audio to Text project!

### 🤝 How to Contribute

#### Reporting Bugs

1. Search [Issues](https://github.com/jessiex1998/audio-to-text-macbookM4/issues) to see if the problem already exists
2. If not, create a new Issue with:
   - Detailed problem description
   - Steps to reproduce
   - Expected behavior
   - Actual behavior
   - System information (macOS version, chip model, memory size)
   - Error logs (if any)

#### Suggesting New Features

1. Create a Feature Request in Issues
2. Describe clearly:
   - Feature requirements
   - Use cases
   - Expected outcomes

#### Submitting Code

1. **Fork the Project**
   ```bash
   # Click the Fork button in the top right of the GitHub page
   ```

2. **Clone Your Fork**
   ```bash
   git clone https://github.com/YOUR_USERNAME/audio-to-text-macbookM4.git
   cd audio-to-text-macbookM4
   ```

3. **Create a Branch**
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b bugfix/your-bug-fix
   ```

4. **Make Changes**
   - Keep code clean and readable
   - Add necessary comments
   - Follow existing code style

5. **Test Your Changes**
   ```bash
   # Ensure the app runs normally
   ./quick_start.sh

   # Test your new feature or fix
   ```

6. **Commit Changes**
   ```bash
   git add .
   git commit -m "feat: add new feature description" # or "fix: fix bug description"
   ```

7. **Push to Your Fork**
   ```bash
   git push origin feature/your-feature-name
   ```

8. **Create Pull Request**
   - Go to your Fork page
   - Click "New Pull Request"
   - Fill in the PR description
   - Wait for review

### 📝 Code Standards

#### JavaScript

```javascript
// Use meaningful variable names
const transcriptionResult = await transcribeFile(file);

// Function comments
/**
 * Transcribe audio file
 * @param {File} file - Audio file to transcribe
 * @param {number} index - File index
 * @returns {Promise<void>}
 */
async function transcribeFile(file, index) {
    // Implementation...
}

// Use async/await instead of Promise.then()
// Good
async function getData() {
    const result = await fetch(url);
    return result.json();
}

// Not recommended
function getData() {
    return fetch(url).then(res => res.json());
}
```

#### HTML/CSS

```html
<!-- Use semantic HTML -->
<article class="result-item">
    <header class="result-header">
        <h2>Title</h2>
    </header>
    <section class="result-content">
        Content
    </section>
</article>

<!-- CSS class names use hyphens -->
<div class="transcript-content">
    <div class="paragraph-number">¶ 1</div>
</div>
```

### 🎯 Commit Message Convention

Use semantic commit messages:

- `feat: add new feature`
- `fix: fix bug`
- `docs: update documentation`
- `style: code format adjustment (doesn't affect functionality)`
- `refactor: refactor code`
- `perf: performance optimization`
- `test: add tests`
- `chore: build tools or auxiliary tools changes`

Example:
```
feat: add speaker diarization feature

- Integrate pyannote.audio library
- Add speaker diarization UI
- Update documentation

Closes #123
```

### 🧪 Testing Checklist

Before submitting a PR, ensure:

- [ ] Code runs normally
- [ ] No console errors
- [ ] UI displays correctly
- [ ] All features work as expected
- [ ] Related documentation updated
- [ ] Necessary comments added

### 📚 Documentation Contributions

Documentation is equally important! You can:

- Fix typos
- Improve phrasing
- Add examples
- Translate documents
- Supplement missing content

### 💬 Discussions and Suggestions

If you have ideas but aren't sure how to implement them:

1. Create a discussion in Issues
2. Join our discussion group (if available)
3. Explain your ideas in a Pull Request

---

## 🌟 Contributors

Thank you to all contributors!

<!-- This section will be automatically generated by GitHub -->

---

## 📞 Contact

- Issues: https://github.com/jessiex1998/audio-to-text-macbookM4/issues
- Email: [Your Email]

---

Thank you for your contribution! 🎉
