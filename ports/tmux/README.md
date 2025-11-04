# hc_black tmux Theme

A high-contrast tmux theme based on VSCode's Dark High Contrast color scheme, featuring pure black backgrounds and vibrant syntax colors with Powerline-style separators.

## Features

- **Pure Black Background** (#000000) for maximum contrast
- **Pure White Foreground** (#FFFFFF) for optimal readability
- **Blue Accent Colors** (#569cd6) for active windows and emphasis
- **Powerline Arrow Separators** for a modern, clean look
- **White Active Pane Borders** for clear visual focus
- **Centralized Color Palette** - sources colors from `palette/colors.sh`

## Preview

```
┌─────────────────────────────────────────────────────────────────────────┐
│  Session   1:vim  2:bash  %Y-%m-%d  %H:%M:%S  hostname             │
└─────────────────────────────────────────────────────────────────────────┘
```

## Installation

### Method 1: Direct Source (Recommended for Centralized Setup)

Add to your `~/.config/tmux/tmux.conf`:

```bash
# Source hc_black theme from centralized location
source-file ~/.config/themes/hc_black/ports/tmux/hc_black.tmux
```

### Method 2: Copy to tmux Config Directory

```bash
# Copy theme file to your tmux themes directory
cp ~/.config/themes/hc_black/ports/tmux/hc_black.tmux ~/.config/tmux/themes/

# Source in tmux.conf
source-file ~/.config/tmux/themes/hc_black.tmux
```

### Method 3: Symlink (Auto-updates with theme changes)

```bash
# Create themes directory if it doesn't exist
mkdir -p ~/.config/tmux/themes

# Create symlink
ln -s ~/.config/themes/hc_black/ports/tmux/hc_black.tmux ~/.config/tmux/themes/hc_black.tmux

# Source in tmux.conf
source-file ~/.config/tmux/themes/hc_black.tmux
```

## Reload Configuration

After installation, reload tmux configuration:

```bash
# Reload entire tmux config
tmux source-file ~/.config/tmux/tmux.conf

# Or reload just the theme
tmux source-file ~/.config/themes/hc_black/ports/tmux/hc_black.tmux
```

## Requirements

### Font Requirements

This theme uses Powerline arrow separators that require a **Nerd Font** or **Powerline-patched font**:

- [Nerd Fonts](https://www.nerdfonts.com/) (recommended)
- [Powerline Fonts](https://github.com/powerline/fonts)

Popular choices:
- JetBrainsMono Nerd Font
- FiraCode Nerd Font
- Hack Nerd Font
- Inconsolata Nerd Font

**Fallback**: If glyphs don't display correctly, edit the theme file and uncomment the ASCII fallback section:

```bash
# Uncomment these lines in hc_black.tmux
right_arrow=">"
left_arrow="<"
right_arrow_thin="|"
left_arrow_thin="|"
```

### Terminal Requirements

- **True Color Support** (24-bit color)
- Terminal emulator must support 256 colors or true color

Test true color support:
```bash
# Run this command to check if your terminal supports true colors
printf "\x1b[38;2;255;100;0mTRUECOLOR\x1b[0m\n"
```

If colors don't look right, add to your shell config:
```bash
export TERM="xterm-256color"
```

## Customization

### Change Active Window Accent

Edit the theme file and modify the `blue` variable mapping:

```bash
# In hc_black.tmux, change this line:
blue="$HC_BLUE"              # Default: #569cd6

# To use cyan instead:
blue="$HC_CYAN"              # Use cyan: #4EC9B0
```

### Modify Status Bar Content

The theme includes two status-right options:

**Default** (date, time, hostname):
```bash
set -g status-right "\
#[fg=${gray},bg=${bg_black}] \
#[fg=${cyan},bg=${bg_black}]${left_arrow_thin}\
#[fg=${fg_white},bg=${bg_black}] %Y-%m-%d \
#[fg=${blue},bg=${bg_black}]${left_arrow_thin}\
#[fg=${fg_white},bg=${bg_black}] %H:%M:%S \
#[fg=${blue},bg=${bg_black}]${left_arrow}\
#[fg=${bg_black},bg=${blue},bold] #H "
```

**Alternative** (hostname and time):
```bash
# Uncomment this in the theme file
set -g status-right "\
#[fg=${blue},bg=${bg_black}]${left_arrow}\
#[fg=${bg_black},bg=${blue},bold] #H \
#[fg=${blue},bg=${bg_black}]${left_arrow_thin}\
#[fg=${fg_white},bg=${bg_black}] %H:%M "
```

### Enable Pane Titles

For tmux 3.2+, you can show pane titles in borders:

```bash
# Uncomment these lines in hc_black.tmux
set -g pane-border-status top
set -g pane-border-format "\
#[fg=${gray}]#[bg=${bg_black}] \
#[fg=${light_blue}]#{pane_index} \
#[fg=${gray}]│ \
#[fg=${fg_white}]#{pane_current_command} \
#[fg=${gray}]"
```

## Color Reference

All colors are sourced from the central palette at `~/.config/themes/hc_black/palette/colors.sh`:

| Variable | Color | Hex | Usage |
|----------|-------|-----|-------|
| `bg_black` | ███ | #000000 | Background |
| `fg_white` | ███ | #FFFFFF | Foreground text |
| `blue` | ███ | #569cd6 | Active windows, accents |
| `cyan` | ███ | #4EC9B0 | Date separator |
| `gray` | ███ | #7c7c7c | Inactive windows |
| `yellow` | ███ | #DCDCAA | Command prompt |
| `red` | ███ | #f44747 | Bell alerts |
| `orange` | ███ | #ce9178 | Activity alerts |

## Troubleshooting

### Arrows Not Displaying

1. **Install a Nerd Font** (recommended): https://www.nerdfonts.com/
2. **Or use ASCII fallback**: Uncomment ASCII characters in theme file
3. **Check font in terminal**: Ensure terminal is using a Powerline-patched font

### Colors Look Wrong

1. **Enable true color support**:
   ```bash
   # Add to ~/.bashrc or ~/.zshrc
   export TERM="xterm-256color"
   ```

2. **Check tmux color support**:
   ```bash
   tmux info | grep Tc
   ```

3. **Verify terminal capabilities**:
   ```bash
   echo $TERM
   # Should show: xterm-256color, tmux-256color, or screen-256color
   ```

### Theme Not Loading

1. **Check file path**:
   ```bash
   ls -la ~/.config/themes/hc_black/ports/tmux/hc_black.tmux
   ```

2. **Check palette file**:
   ```bash
   ls -la ~/.config/themes/hc_black/palette/colors.sh
   ```

3. **Make theme executable**:
   ```bash
   chmod +x ~/.config/themes/hc_black/ports/tmux/hc_black.tmux
   ```

4. **Check for errors**:
   ```bash
   tmux source-file ~/.config/themes/hc_black/ports/tmux/hc_black.tmux
   ```

## Version

Current version: **1.0.0**

## License

MIT License - See main repository for details

## Related

- [Neovim Port](../neovim/README.md)
- [Main Theme Repository](../../README.md)
- [Color Palette Reference](../../palette/README.md)
