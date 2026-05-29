# GitHub 推送指南

项目已经准备好推送到 GitHub！

## 📋 已完成的准备工作

✅ 创建了 .gitignore 文件
✅ 创建了 LICENSE (MIT)
✅ 完善了中英文 README
✅ 创建了贡献指南 (CONTRIBUTING.md)
✅ 创建了安装脚本 (install.sh)
✅ 初始化了 git 仓库
✅ 创建了初始提交
✅ 添加了远程仓库地址

## 🚀 推送到 GitHub

### 方法 1：使用 HTTPS（推荐）

```bash
# 确保你已经登录 GitHub
# 如果使用个人访问令牌（Personal Access Token）
git push -u origin main
```

系统会提示输入：
- **Username**: `jessiex1998`
- **Password**: 你的 GitHub Personal Access Token（不是密码）

### 方法 2：使用 SSH

```bash
# 如果你已经配置了 SSH 密钥
git remote set-url origin git@github.com:jessiex1998/audio-to-text-macbookM4.git
git push -u origin main
```

### 方法 3：使用 GitHub CLI

```bash
# 安装 GitHub CLI（如果未安装）
brew install gh

# 登录
gh auth login

# 推送
git push -u origin main
```

---

## 🔑 获取 Personal Access Token

如果你还没有 Personal Access Token：

1. 访问 https://github.com/settings/tokens
2. 点击 "Generate new token" → "Generate new token (classic)"
3. 选择权限：
   - ✅ `repo` (完整的仓库权限)
4. 点击 "Generate token"
5. **立即复制并保存 token**（只显示一次）
6. 在推送时将 token 作为密码使用

---

## ✅ 推送后的检查

推送成功后，访问你的仓库：
```
https://github.com/jessiex1998/audio-to-text-macbookM4
```

确认：
- [ ] README 显示正确
- [ ] 所有文件都已上传
- [ ] LICENSE 文件存在
- [ ] 可以看到初始提交信息

---

## 📝 后续步骤

### 1. 设置仓库描述

在 GitHub 仓库页面，点击 "About" 旁边的设置图标，添加：

**描述**：
```
High-performance local audio transcription app for Mac M-series chips with Metal acceleration
```

**主题标签**：
```
whisper, speech-recognition, macos, apple-silicon, transcription, markdown, local-ai, translation, m4, metal
```

**网站**（可选）：
```
https://github.com/jessiex1998/audio-to-text-macbookM4
```

### 2. 创建 Release（可选）

```bash
# 创建第一个标签
git tag -a v1.0.0 -m "Release v1.0.0 - Initial Release"
git push origin v1.0.0
```

然后在 GitHub 上创建 Release。

### 3. 添加 GitHub Topics

在仓库页面点击设置图标，添加相关话题：
- whisper
- speech-recognition
- macos
- apple-silicon
- audio-transcription
- markdown
- metal-acceleration
- m4
- ollama
- qwen

---

## 🎯 推荐的仓库设置

在 GitHub 仓库设置中：

1. **General**
   - ✅ 勾选 "Wikis"（如果需要）
   - ✅ 勾选 "Issues"
   - ✅ 勾选 "Preserve this repository"

2. **Issues**
   - 创建 Issue 模板（Bug Report, Feature Request）

3. **Pull Requests**
   - ✅ 勾选 "Allow squash merging"
   - ✅ 勾选 "Automatically delete head branches"

---

## 📊 添加徽章（可选）

在 README 中已经包含了基础徽章，你也可以添加更多：

```markdown
![GitHub stars](https://img.shields.io/github/stars/jessiex1998/audio-to-text-macbookM4)
![GitHub forks](https://img.shields.io/github/forks/jessiex1998/audio-to-text-macbookM4)
![GitHub issues](https://img.shields.io/github/issues/jessiex1998/audio-to-text-macbookM4)
![GitHub last commit](https://img.shields.io/github/last-commit/jessiex1998/audio-to-text-macbookM4)
```

---

## 🔒 安全建议

- ❌ 不要提交 `.env` 文件或包含敏感信息的文件
- ❌ 不要提交个人访问令牌
- ❌ 不要提交音频文件或大型二进制文件
- ✅ 使用 .gitignore 排除临时文件

---

## 🐛 常见问题

### Q: 推送失败，提示 "Authentication failed"

A: 确保你使用的是 Personal Access Token 而不是密码。GitHub 已经停止支持密码认证。

### Q: 推送成功但 README 没有显示图标

A: GitHub 可能需要几分钟来渲染徽章。刷新页面或等待几分钟。

### Q: 仓库太大

A: 检查是否误添加了 `whisper.cpp/models/*.bin` 文件。这些文件应该在 .gitignore 中。

```bash
# 如果误添加了大文件，移除它们
git filter-branch --force --index-filter \
  "git rm --cached --ignore-unmatch whisper.cpp/models/*.bin" \
  --prune-empty --tag-name-filter cat -- --all
```

---

## 📮 需要帮助？

如果遇到问题：
1. 查看 GitHub 文档：https://docs.github.com
2. 查看 Git 文档：https://git-scm.com/doc
3. 在项目中创建 Issue

---

祝推送顺利！🚀
