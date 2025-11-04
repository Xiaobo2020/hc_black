# hc_black iTerm2 Color Scheme

高对比度黑色主题的 iTerm2 配色方案，提供最大对比度和可读性。

## 特性

- **纯黑背景** (#000000) - 最大对比度
- **纯白前景** (#FFFFFF) - 清晰的文本
- **16 色 ANSI 调色板** - 与 Neovim 和 tmux 主题完全一致
- **语义化颜色** - 每种颜色都有特定的语义角色
- **高可访问性** - WCAG AAA 对比度标准

## 颜色方案预览

### ANSI 颜色

| 颜色 | 普通 | 明亮 | 用途 |
|------|------|------|------|
| Black | #000000 | #808080 | 背景、暗色元素 |
| Red | #f44747 | #f44747 | 错误、删除 |
| Green | #7ca668 | #b5cea8 | 注释、成功、添加 |
| Yellow | #DCDCAA | #DCDCAA | 函数、警告 |
| Blue | #569cd6 | #9cdcfe | 关键字、信息 |
| Magenta | #C586C0 | #C586C0 | 控制流 |
| Cyan | #4EC9B0 | #4EC9B0 | 类型、类 |
| White | #FFFFFF | #FFFFFF | 前景、文本 |

### UI 颜色

| 元素 | 颜色 | 说明 |
|------|------|------|
| 背景 | #000000 | 纯黑背景 |
| 前景 | #FFFFFF | 纯白文本 |
| 光标 | #FFFFFF | 白色光标 |
| 光标文本 | #000000 | 光标下的文本 |
| 选区 | #264F78 | 选中文本背景 |
| 选区文本 | #FFFFFF | 选中的文本 |
| 链接 | #9cdcfe | 可点击链接 |
| 徽章 | #f44747 | 通知徽章 |

## 安装方法

### 方法 1: 双击安装（推荐）

1. **打开 iTerm2 配色文件**:
   ```bash
   open ~/.config/themes/hc_black/ports/iterm2/hc_black.itermcolors
   ```

2. **自动导入** - iTerm2 会自动导入配色方案

3. **应用主题**:
   - 打开 iTerm2 → `Preferences` (⌘+,)
   - 进入 `Profiles` → `Colors`
   - 在 `Color Presets...` 下拉菜单中选择 `hc_black`

### 方法 2: 手动导入

1. **打开 iTerm2 偏好设置**:
   ```
   iTerm2 → Preferences (⌘+,)
   ```

2. **导航到颜色设置**:
   ```
   Profiles → Colors → Color Presets... → Import...
   ```

3. **选择配色文件**:
   ```
   ~/.config/themes/hc_black/ports/iterm2/hc_black.itermcolors
   ```

4. **应用配色方案**:
   - 在 `Color Presets...` 下拉菜单中选择 `hc_black`

### 方法 3: 使用安装脚本

```bash
# 运行主题安装脚本
~/.config/themes/hc_black/scripts/install.sh
```

然后在 iTerm2 中手动应用配色（脚本会提示步骤）。

## 应用配色

### 仅当前会话

1. 右键点击 iTerm2 窗口
2. 选择 `Edit Session...`
3. 进入 `Colors` 标签
4. 从 `Color Presets...` 选择 `hc_black`

### 应用到默认配置

1. 打开 `Preferences` (⌘+,)
2. 进入 `Profiles`
3. 选择你的默认配置（通常是 "Default"）
4. 进入 `Colors` 标签
5. 从 `Color Presets...` 选择 `hc_black`

### 创建新配置

1. 打开 `Preferences` (⌘+,)
2. 进入 `Profiles`
3. 点击左下角的 `+` 创建新配置
4. 命名为 "hc_black" 或你喜欢的名字
5. 进入 `Colors` 标签
6. 从 `Color Presets...` 选择 `hc_black`

## 配置建议

### 字体推荐

为了获得最佳体验，推荐使用以下字体：

- **JetBrains Mono Nerd Font** (推荐)
- **FiraCode Nerd Font**
- **Hack Nerd Font**
- **Inconsolata Nerd Font**
- **SF Mono** (macOS 自带)

设置字体：
```
Preferences → Profiles → Text → Font
```

推荐字体大小：13-14pt

### 其他设置

#### 文本渲染

```
Preferences → Profiles → Text
```

建议设置：
- ✅ Anti-aliased
- ✅ Use thin strokes for anti-aliased text
- ✅ Use built-in Powerline glyphs (如果使用 Powerline)

#### 光标

```
Preferences → Profiles → Text → Cursor
```

推荐设置：
- 样式：Box（方块）或 Vertical Bar（竖线）
- ✅ Blinking cursor

#### 窗口透明度

如果想要透明背景：
```
Preferences → Profiles → Window → Transparency
```

建议：0-20% 透明度（保持高对比度）

#### 终端类型

```
Preferences → Profiles → Terminal → Report Terminal Type
```

设置为：`xterm-256color`

## 与其他工具配合

hc_black 主题在多个工具中保持一致的配色：

### Neovim
```lua
-- 在 LazyVim 配置中
vim.cmd("colorscheme hc_black")
```

### tmux
```bash
# 在 tmux.conf 中
source-file ~/.config/themes/hc_black/ports/tmux/hc_black.tmux
```

### 验证颜色

在 iTerm2 中运行以下命令验证颜色：

```bash
# 测试 ANSI 颜色
for i in {0..15}; do
  printf "\e[48;5;${i}m  %3d  \e[0m" $i
  [ $(( ($i + 1) % 8 )) -eq 0 ] && echo
done

# 测试真彩色支持
printf "\x1b[38;2;255;100;0mTRUECOLOR\x1b[0m\n"
```

如果看到橙色的 "TRUECOLOR" 文字，说明真彩色支持正常。

## 故障排除

### 颜色看起来不对

1. **检查终端类型**:
   ```bash
   echo $TERM
   ```
   应该输出 `xterm-256color` 或类似的

2. **确保使用 RGB 模式**:
   ```
   Preferences → Profiles → Terminal → Report Terminal Type
   设置为: xterm-256color
   ```

3. **检查最小对比度**:
   ```
   Preferences → Profiles → Colors → Minimum Contrast
   设置为: 0
   ```

### 配色方案未出现

1. 重启 iTerm2
2. 重新导入配色文件
3. 检查文件路径是否正确

### 字体显示问题

确保安装了支持 Powerline 的字体，特别是如果使用 tmux 或 vim-airline。

### 与 tmux 颜色不匹配

确保 tmux 配置中包含：
```bash
set -g default-terminal "tmux-256color"
set -ga terminal-overrides ",*256col*:Tc"
```

## 自定义

### 调整特定颜色

如果想要调整特定颜色：

1. 导出当前配色:
   ```
   Preferences → Profiles → Colors → Color Presets... → Export...
   ```

2. 用文本编辑器打开 `.itermcolors` 文件

3. 修改对应的 RGB 值（范围 0-1）

4. 重新导入修改后的配色

### 创建变体

可以基于 hc_black 创建自己的变体：

```bash
cp ~/.config/themes/hc_black/ports/iterm2/hc_black.itermcolors \
   ~/.config/themes/hc_black/ports/iterm2/my_variant.itermcolors
```

然后编辑 `my_variant.itermcolors` 进行自定义。

## 颜色参考

### RGB 值（0-255）

```
Black:       rgb(0, 0, 0)
Red:         rgb(244, 71, 71)
Green:       rgb(124, 166, 104)
Yellow:      rgb(220, 220, 170)
Blue:        rgb(86, 156, 214)
Magenta:     rgb(197, 134, 192)
Cyan:        rgb(78, 201, 176)
White:       rgb(255, 255, 255)

Bright Black:   rgb(128, 128, 128)
Bright Green:   rgb(181, 206, 168)
Bright Blue:    rgb(156, 220, 254)
```

### 十六进制值

```
Background:  #000000
Foreground:  #FFFFFF
Selection:   #264F78
Cursor:      #FFFFFF
Links:       #9cdcfe
```

## 更多信息

- **主题文档**: [../../README.md](../../README.md)
- **调色板参考**: [../../palette/README.md](../../palette/README.md)
- **Neovim 配置**: [../neovim/README.md](../neovim/README.md)
- **tmux 配置**: [../tmux/README.md](../tmux/README.md)

## 版本

- **版本**: 1.0.0
- **兼容性**: iTerm2 3.0+
- **创建日期**: 2025-11-04

## 许可证

MIT License - 详见主仓库

---

**享受最大对比度和可读性！** 🎨

