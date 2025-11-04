# hc_black Color Palette

This directory contains the **single source of truth** for all colors used in the hc_black theme.

## Files

- **`colors.json`** - Master palette definition with Hex, RGB, HSL values and color roles
- **`colors.lua`** - Lua export for Neovim and Lua-based tools
- **`colors.sh`** - Shell script export for tmux, zsh, and bash scripts

## Color Categories

### Base Colors
| Color | Hex | Preview | Role |
|-------|-----|---------|------|
| Background | `#000000` | ![#000000](https://via.placeholder.com/30/000000/000000.png) | Primary background - pure black |
| Foreground | `#FFFFFF` | ![#FFFFFF](https://via.placeholder.com/30/FFFFFF/FFFFFF.png) | Primary text - pure white |

### Syntax Colors
| Color | Hex | Preview | Role |
|-------|-----|---------|------|
| Comment | `#7ca668` | ![#7ca668](https://via.placeholder.com/30/7ca668/7ca668.png) | Comments |
| Blue | `#569cd6` | ![#569cd6](https://via.placeholder.com/30/569cd6/569cd6.png) | Keywords, types |
| Cyan | `#4EC9B0` | ![#4EC9B0](https://via.placeholder.com/30/4EC9B0/4EC9B0.png) | Classes, namespaces |
| Yellow | `#DCDCAA` | ![#DCDCAA](https://via.placeholder.com/30/DCDCAA/DCDCAA.png) | Functions |
| Purple | `#C586C0` | ![#C586C0](https://via.placeholder.com/30/C586C0/C586C0.png) | Control flow |
| Orange | `#ce9178` | ![#ce9178](https://via.placeholder.com/30/ce9178/ce9178.png) | Strings |
| Light Blue | `#9cdcfe` | ![#9cdcfe](https://via.placeholder.com/30/9cdcfe/9cdcfe.png) | Variables |
| Light Green | `#b5cea8` | ![#b5cea8](https://via.placeholder.com/30/b5cea8/b5cea8.png) | Numbers |
| Red | `#f44747` | ![#f44747](https://via.placeholder.com/30/f44747/f44747.png) | Errors |

### UI Colors
| Color | Hex | Preview | Role |
|-------|-----|---------|------|
| Gray | `#7c7c7c` | ![#7c7c7c](https://via.placeholder.com/30/7c7c7c/7c7c7c.png) | Inactive elements |
| Dark Gray | `#808080` | ![#808080](https://via.placeholder.com/30/808080/808080.png) | Borders |
| Light Gray | `#d4d4d4` | ![#d4d4d4](https://via.placeholder.com/30/d4d4d4/d4d4d4.png) | Operators |
| Selection | `#264F78` | ![#264F78](https://via.placeholder.com/30/264F78/264F78.png) | Visual selection |
| Visual | `#008000` | ![#008000](https://via.placeholder.com/30/008000/008000.png) | Search highlight |

### Git Colors
| Color | Hex | Preview | Role |
|-------|-----|---------|------|
| Add | `#b5cea8` | ![#b5cea8](https://via.placeholder.com/30/b5cea8/b5cea8.png) | Added lines |
| Change | `#569cd6` | ![#569cd6](https://via.placeholder.com/30/569cd6/569cd6.png) | Modified lines |
| Delete | `#f44747` | ![#f44747](https://via.placeholder.com/30/f44747/f44747.png) | Deleted lines |

### Diagnostic Colors
| Color | Hex | Preview | Role |
|-------|-----|---------|------|
| Error | `#f44747` | ![#f44747](https://via.placeholder.com/30/f44747/f44747.png) | Error messages |
| Warn | `#ce9178` | ![#ce9178](https://via.placeholder.com/30/ce9178/ce9178.png) | Warnings |
| Info | `#9cdcfe` | ![#9cdcfe](https://via.placeholder.com/30/9cdcfe/9cdcfe.png) | Info messages |
| Hint | `#4EC9B0` | ![#4EC9B0](https://via.placeholder.com/30/4EC9B0/4EC9B0.png) | Hints |
| Ok | `#b5cea8` | ![#b5cea8](https://via.placeholder.com/30/b5cea8/b5cea8.png) | Success |

## Usage

### In Neovim (Lua)
```lua
local colors = require('themes.hc_black.palette.colors')
vim.api.nvim_set_hl(0, 'Comment', { fg = colors.comment, italic = true })
```

### In tmux
```bash
# Source the colors
source-file ~/.config/themes/hc_black/palette/colors.sh

# Or use directly in tmux.conf
set -g status-style "fg=#FFFFFF,bg=#000000"
```

### In Shell Scripts
```bash
source ~/.config/themes/hc_black/palette/colors.sh
echo "Error: $HC_RED"
```

## Modifying Colors

To change any color in the theme:

1. Edit `colors.json` (the master file)
2. Run the generation script: `../scripts/generate.sh`
3. This will regenerate `colors.lua` and `colors.sh` automatically
4. Reload your tools (Neovim, tmux, etc.)

## Design Philosophy

The hc_black palette follows these principles:

1. **Maximum Contrast** - Pure black background (#000000) with pure white foreground (#FFFFFF)
2. **Accessibility** - All colors have sufficient contrast ratios for readability
3. **Semantic Meaning** - Each color has a specific role and purpose
4. **Consistency** - Same colors used across all tools and ports
5. **Terminal Optimized** - Colors chosen to work well in terminal environments

## Version History

- **1.0.0** (2025-11-04) - Initial release
  - Extracted from VSCode Dark High Contrast theme
  - Optimized for terminal environments
  - Added comprehensive color roles and documentation
