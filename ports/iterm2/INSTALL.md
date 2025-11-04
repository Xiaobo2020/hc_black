# iTerm2 hc_black 快速安装指南

## 最快安装方法（推荐）⚡

在终端中运行：

```bash
open ~/.config/themes/hc_black/ports/iterm2/hc_black.itermcolors
```

iTerm2 会自动导入配色方案！

## 应用配色

导入后，需要应用配色：

1. 打开 iTerm2
2. 按 `⌘ + ,` 打开偏好设置
3. 进入 **Profiles** → **Colors**
4. 点击右下角的 **Color Presets...**
5. 选择 **hc_black**

完成！✨

## 其他安装方法

### 方法 1: 使用安装脚本

```bash
~/.config/themes/hc_black/scripts/install.sh
```

按照脚本提示完成安装。

### 方法 2: 手动导入

1. 打开 iTerm2
2. 按 `⌘ + ,` 打开偏好设置
3. 进入 **Profiles** → **Colors**
4. 点击 **Color Presets...** → **Import...**
5. 导航到并选择：
   ```
   ~/.config/themes/hc_black/ports/iterm2/hc_black.itermcolors
   ```
6. 从 **Color Presets...** 选择 **hc_black**

## 验证安装

在 iTerm2 中运行：

```bash
# 显示 ANSI 颜色
for i in {0..15}; do
  printf "\e[48;5;${i}m  %3d  \e[0m" $i
  [ $(( ($i + 1) % 8 )) -eq 0 ] && echo
done
```

你应该看到纯黑背景上的彩色方块。

## 推荐设置

### 字体

推荐使用 Nerd Font 系列字体以获得最佳体验：

```
Preferences → Profiles → Text → Font
```

推荐字体：
- **JetBrains Mono Nerd Font**
- **FiraCode Nerd Font**
- **Hack Nerd Font**

字体大小：13-14pt

### 终端类型

```
Preferences → Profiles → Terminal → Report Terminal Type
```

设置为：`xterm-256color`

### 文本渲染

```
Preferences → Profiles → Text
```

启用：
- ✅ Anti-aliased
- ✅ Use thin strokes for anti-aliased text

## 配合其他工具

### 与 Neovim 配合

```lua
-- LazyVim 配置
vim.cmd("colorscheme hc_black")
```

### 与 tmux 配合

```bash
# 在 ~/.config/tmux/tmux.conf 中
source-file ~/.config/themes/hc_black/ports/tmux/hc_black.tmux
```

## 故障排除

### 配色方案没有出现

1. 重启 iTerm2
2. 重新导入配色文件
3. 检查文件路径是否正确

### 颜色显示不正确

确保终端类型设置正确：
```bash
echo $TERM
# 应显示: xterm-256color
```

### 需要帮助？

查看完整文档：[README.md](README.md)

---

**享受高对比度的终端体验！** 🎨

