# hc_black - High Contrast Black Theme

A professional, centrally-managed high-contrast theme system based on VSCode's Dark High Contrast color scheme. Pure black backgrounds meet vibrant syntax colors for optimal readability in terminal environments.

## Features

- **🎨 Centralized Color Palette** - Single source of truth for all colors
- **🔌 Multiple Ports** - Neovim, tmux, iTerm2, and easily extensible to other tools
- **♿ Accessibility First** - Maximum contrast (pure black + pure white) for readability
- **🚀 Professional Quality** - Well-documented, tested, and maintainable
- **🔧 Easy Management** - Automated scripts for installation, syncing, and validation
- **📦 Modular Design** - Add new tool ports without touching core palette

## Color Scheme

**Philosophy**: Maximum contrast with semantic color roles

| Element | Color | Hex | Notes |
|---------|-------|-----|-------|
| Background | ![#000000](https://via.placeholder.com/20/000000/000000.png) | #000000 | Pure black |
| Foreground | ![#FFFFFF](https://via.placeholder.com/20/FFFFFF/FFFFFF.png) | #FFFFFF | Pure white |
| Keywords | ![#569cd6](https://via.placeholder.com/20/569cd6/569cd6.png) | #569cd6 | Blue |
| Strings | ![#ce9178](https://via.placeholder.com/20/ce9178/ce9178.png) | #ce9178 | Orange |
| Functions | ![#DCDCAA](https://via.placeholder.com/20/DCDCAA/DCDCAA.png) | #DCDCAA | Yellow |
| Variables | ![#9cdcfe](https://via.placeholder.com/20/9cdcfe/9cdcfe.png) | #9cdcfe | Light Blue |
| Types | ![#4EC9B0](https://via.placeholder.com/20/4EC9B0/4EC9B0.png) | #4EC9B0 | Cyan |
| Comments | ![#7ca668](https://via.placeholder.com/20/7ca668/7ca668.png) | #7ca668 | Green |
| Control Flow | ![#C586C0](https://via.placeholder.com/20/C586C0/C586C0.png) | #C586C0 | Purple |
| Numbers | ![#b5cea8](https://via.placeholder.com/20/b5cea8/b5cea8.png) | #b5cea8 | Light Green |
| Errors | ![#f44747](https://via.placeholder.com/20/f44747/f44747.png) | #f44747 | Red |

See [palette/README.md](palette/README.md) for complete color reference.

## Project Structure

```
~/.config/themes/hc_black/
├── palette/              # Central color definitions
│   ├── colors.json      # Master palette (SSOT)
│   ├── colors.lua       # Lua export for Neovim
│   ├── colors.sh        # Shell export for tmux/bash
│   └── README.md        # Palette documentation
├── ports/               # Tool-specific implementations
│   ├── neovim/         # Neovim colorscheme
│   │   ├── hc_black.lua
│   │   ├── loader.lua
│   │   └── README.md
│   ├── tmux/           # tmux theme
│   │   ├── hc_black.tmux
│   │   └── README.md
│   └── iterm2/         # iTerm2 color scheme
│       ├── hc_black.itermcolors
│       └── README.md
├── scripts/            # Automation tools
│   ├── generate.sh    # Regenerate exports from colors.json
│   ├── install.sh     # Install theme for all tools
│   ├── sync.sh        # Sync changes to installed locations
│   └── validate.sh    # Validate consistency and installation
├── docs/              # Documentation
│   ├── CONTRIBUTING.md
│   └── CHANGELOG.md
├── templates/         # Port templates
│   └── port_template.md
├── LICENSE
├── VERSION
└── README.md         # This file
```

## Quick Start

### Installation

```bash
# Install all ports automatically
~/.config/themes/hc_black/scripts/install.sh

# Or install individually:

# For Neovim
cp ~/.config/themes/hc_black/ports/neovim/hc_black.lua ~/.config/nvim/colors/

# For tmux
echo "source-file ~/.config/themes/hc_black/ports/tmux/hc_black.tmux" >> ~/.config/tmux/tmux.conf
```

### Usage

**Neovim:**
```vim
:colorscheme hc_black
```

Or in your Neovim config:
```lua
vim.cmd("colorscheme hc_black")
```

**tmux:**
```bash
# Reload tmux configuration
tmux source-file ~/.config/tmux/tmux.conf
```

## Management Scripts

### Install Theme
```bash
# Install theme to all supported tools
./scripts/install.sh
```

### Sync Changes
```bash
# Sync palette changes to all installed locations
./scripts/sync.sh
```

### Validate Installation
```bash
# Check consistency and installation status
./scripts/validate.sh
```

### Regenerate Exports
```bash
# Regenerate colors.lua and colors.sh from colors.json
./scripts/generate.sh
```

## Customization

### Modifying Colors

1. Edit the master palette:
   ```bash
   vim ~/.config/themes/hc_black/palette/colors.json
   ```

2. Regenerate exports:
   ```bash
   ~/.config/themes/hc_black/scripts/generate.sh
   ```

3. Sync changes:
   ```bash
   ~/.config/themes/hc_black/scripts/sync.sh
   ```

### Adding New Tool Ports

1. Review the port template:
   ```bash
   cat ~/.config/themes/hc_black/templates/port_template.md
   ```

2. Create new port directory:
   ```bash
   mkdir -p ~/.config/themes/hc_black/ports/your_tool
   ```

3. Implement the port using the centralized palette:
   - For Lua-based tools: Source `palette/colors.lua`
   - For shell-based tools: Source `palette/colors.sh`

4. Add documentation:
   ```bash
   cp templates/port_template.md ports/your_tool/README.md
   # Edit as needed
   ```

See [docs/CONTRIBUTING.md](docs/CONTRIBUTING.md) for detailed guidelines.

## Requirements

### Neovim Port
- Neovim 0.8+ (for Lua API)
- True color terminal support

### tmux Port
- tmux 2.9+ (for true color support)
- Nerd Font or Powerline-patched font (for Powerline arrows)
- True color terminal

### Scripts
- bash 4.0+
- jq (for generate.sh)
- Standard Unix tools (grep, sed, awk)

## Troubleshooting

### Colors Look Wrong

1. **Check terminal true color support:**
   ```bash
   printf "\x1b[38;2;255;100;0mTRUECOLOR\x1b[0m\n"
   ```

2. **Enable true color in shell config:**
   ```bash
   export TERM="xterm-256color"
   ```

3. **For tmux, add to tmux.conf:**
   ```bash
   set -g default-terminal "tmux-256color"
   set -ga terminal-overrides ",*256col*:Tc"
   ```

### Theme Not Loading

1. **Validate installation:**
   ```bash
   ~/.config/themes/hc_black/scripts/validate.sh
   ```

2. **Check file permissions:**
   ```bash
   ls -l ~/.config/themes/hc_black/ports/
   ```

3. **Verify palette files:**
   ```bash
   ls -l ~/.config/themes/hc_black/palette/
   ```

## Port-Specific Documentation

- [Neovim Port](ports/neovim/README.md) - Full Neovim configuration guide (LazyVim compatible)
- [tmux Port](ports/tmux/README.md) - tmux theme customization
- [iTerm2 Port](ports/iterm2/README.md) - iTerm2 color scheme installation
- [Color Palette](palette/README.md) - Complete color reference

## Design Principles

1. **Single Source of Truth** - All colors defined in `palette/colors.json`
2. **Maximum Contrast** - Pure black (#000000) background for optimal readability
3. **Semantic Colors** - Each color has a specific semantic role
4. **Accessibility** - WCAG AAA contrast ratios for text
5. **Consistency** - Same colors across all tools and ports
6. **Modularity** - Easy to add new ports without changing core
7. **Documentation** - Every port and feature is well-documented

## Version History

See [docs/CHANGELOG.md](docs/CHANGELOG.md) for detailed version history.

**Current Version**: 1.0.0 (2025-11-04)
- Initial release
- Neovim port with full Tree-sitter support (v2.0 - LazyVim compatible)
- tmux port with Powerline arrows
- iTerm2 color scheme
- Centralized palette system
- Automated management scripts

## Contributing

Contributions are welcome! Please see [docs/CONTRIBUTING.md](docs/CONTRIBUTING.md) for:
- Code of conduct
- How to add new ports
- Color modification guidelines
- Testing requirements
- Pull request process

## Inspiration

This theme is inspired by:
- **VSCode Dark High Contrast** - The original color scheme
- **Catppuccin** - Professional theme structure
- **Dracula** - Multi-tool port approach
- **Nord** - Centralized palette system

## License

MIT License - see [LICENSE](LICENSE) file for details.

## Author

Created and maintained by [Your Name]

## Links

- **GitHub**: (Add your repository URL)
- **Issues**: (Add your issues URL)
- **Discussions**: (Add your discussions URL)

---

**Made with ❤️ for terminal enthusiasts who value maximum contrast and readability**
