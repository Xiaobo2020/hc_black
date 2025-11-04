# hc_black Neovim Colorscheme

A high-contrast Neovim colorscheme based on VSCode's Dark High Contrast theme, featuring pure black backgrounds, vibrant syntax colors, and comprehensive Tree-sitter support.

## Features

- **Pure Black Background** (#000000) for maximum contrast and readability
- **Pure White Foreground** (#FFFFFF) for clear text
- **Full Tree-sitter Support** - Modern syntax highlighting with all @-prefixed groups
- **LSP Semantic Tokens** - Enhanced highlighting for LSP-aware language servers
- **LSP Diagnostics** - Clear error, warning, info, and hint messages
- **Plugin Integrations**:
  - Telescope (fuzzy finder)
  - Neo-tree (file explorer)
  - WhichKey (keybinding help)
  - Git Signs (git gutter indicators)
  - Indent Blankline (indentation guides)
- **Terminal Colors** - 16 ANSI colors for integrated terminal
- **Centralized Palette** - Sources colors from `palette/colors.lua`

## Preview

### JavaScript/TypeScript
```javascript
// Keywords: blue, Functions: yellow, Strings: orange
import { useState } from 'react';

function Component() {
  const [state, setState] = useState(0);
  return <div>Count: {state}</div>;
}
```

### Python
```python
# Comments: green, Types: cyan, Numbers: light green
def calculate_sum(numbers: list[int]) -> int:
    """Calculate sum of numbers."""
    return sum(numbers)
```

## Installation

### Prerequisites

- Neovim 0.8+ (for modern Lua API)
- True color terminal support
- Optional: LSP setup for semantic tokens
- Optional: Tree-sitter parsers for enhanced highlighting

### Method 1: Automatic (Recommended)

```bash
# Install using the central installation script
~/.config/themes/hc_black/scripts/install.sh
```

### Method 2: Manual Installation

```bash
# Copy colorscheme to Neovim colors directory
cp ~/.config/themes/hc_black/ports/neovim/hc_black.lua ~/.config/nvim/colors/

# For LazyVim users, update lua/plugins/colorscheme.lua
```

### Method 3: Direct Reference

For LazyVim or plugin-managed configs, you can reference the centralized location:

```lua
-- In lua/plugins/colorscheme.lua
return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "hc_black",
    },
  },
}
```

Then ensure the colorscheme is in your `colors/` directory:
```bash
mkdir -p ~/.config/nvim/colors
cp ~/.config/themes/hc_black/ports/neovim/hc_black.lua ~/.config/nvim/colors/
```

## Usage

### Basic Usage

```vim
" In your init.vim
colorscheme hc_black
```

Or in Lua:
```lua
-- In your init.lua
vim.cmd("colorscheme hc_black")
```

### LazyVim Configuration

Create or edit `~/.config/nvim/lua/plugins/colorscheme.lua`:

```lua
return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "hc_black",
    },
  },
}
```

### Testing the Colorscheme

Open Neovim and run:
```vim
:colorscheme hc_black
```

## Customization

### Overriding Specific Highlights

Create `~/.config/nvim/after/colors/hc_black.lua`:

```lua
-- Example: Change comment color to blue
vim.api.nvim_set_hl(0, 'Comment', { fg = '#569cd6', italic = true })

-- Example: Change function color
vim.api.nvim_set_hl(0, '@function', { fg = '#DCDCAA', bold = true })
```

### Modifying Core Colors

To change colors across all tools:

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

4. Reload Neovim:
   ```vim
   :colorscheme hc_black
   ```

## Syntax Highlighting

### Language Support

Fully tested with:
- JavaScript/TypeScript (React, Vue, Node.js)
- Python
- Rust
- Go
- Lua
- Markdown
- JSON/YAML
- Shell scripts
- C/C++
- HTML/CSS

### Tree-sitter Groups

Supported Tree-sitter highlight groups:

| Group | Color | Usage |
|-------|-------|-------|
| @comment | Green (#7ca668) | Comments |
| @function | Yellow (#DCDCAA) | Function names |
| @function.call | Yellow (#DCDCAA) | Function calls |
| @keyword | Blue (#569cd6) | Language keywords |
| @keyword.return | Purple (#C586C0) | Return statements |
| @keyword.conditional | Purple (#C586C0) | If/else/switch |
| @variable | Light Blue (#9cdcfe) | Variables |
| @variable.builtin | Blue (#569cd6) | Built-in variables |
| @type | Cyan (#4EC9B0) | Type definitions |
| @string | Orange (#ce9178) | String literals |
| @number | Light Green (#b5cea8) | Numeric literals |
| @operator | Gray (#d4d4d4) | Operators (+, -, *, etc.) |
| @punctuation | White (#FFFFFF) | Delimiters |

See [full list](hc_black.lua#L189-L227) in the colorscheme file.

## LSP Integration

### Semantic Tokens

Requires Neovim 0.9+ and LSP server with semantic tokens support.

Supported tokens:
- Variables
- Functions
- Methods
- Classes
- Namespaces
- And more...

### Diagnostics

| Level | Color | Style |
|-------|-------|-------|
| Error | Red (#f44747) | Undercurl |
| Warn | Orange (#ce9178) | Undercurl |
| Info | Light Blue (#9cdcfe) | Undercurl |
| Hint | Cyan (#4EC9B0) | Undercurl |

## Plugin Support

### Telescope

- Border: Gray
- Selection: Blue background
- Matching: Yellow (bold)

### Neo-tree (or file explorers)

- Directory: Light Blue
- Git added: Light Green
- Git modified: Blue
- Git deleted: Red

### WhichKey

- Key: Yellow (bold)
- Group: Cyan

### Git Signs

- Add: Light Green
- Change: Blue
- Delete: Red

### Indent Blankline

- Indent guides: Dark Gray (#404040)

## Color Reference

Complete color palette used in this colorscheme:

| Color Name | Hex | RGB | Usage |
|------------|-----|-----|-------|
| Background | #000000 | 0, 0, 0 | Main background |
| Foreground | #FFFFFF | 255, 255, 255 | Main text |
| Comment | #7ca668 | 124, 166, 104 | Comments |
| Blue | #569cd6 | 86, 156, 214 | Keywords, types |
| Cyan | #4EC9B0 | 78, 201, 176 | Classes, namespaces |
| Yellow | #DCDCAA | 220, 220, 170 | Functions |
| Purple | #C586C0 | 197, 134, 192 | Control flow |
| Orange | #ce9178 | 206, 145, 120 | Strings |
| Light Blue | #9cdcfe | 156, 220, 254 | Variables |
| Light Green | #b5cea8 | 181, 206, 168 | Numbers |
| Red | #f44747 | 244, 71, 71 | Errors |

## Troubleshooting

### Colors Look Wrong

1. **Enable true color support:**
   ```lua
   vim.opt.termguicolors = true
   ```

2. **Check terminal capabilities:**
   ```vim
   :echo has('termguicolors')
   " Should return 1
   ```

3. **Set terminal type in shell config:**
   ```bash
   export TERM="xterm-256color"
   ```

### Theme Not Loading

1. **Verify colorscheme file exists:**
   ```bash
   ls ~/.config/nvim/colors/hc_black.lua
   ```

2. **Check for errors:**
   ```vim
   :colorscheme hc_black
   " Check for error messages
   ```

3. **Verify palette file:**
   ```bash
   ls ~/.config/themes/hc_black/palette/colors.lua
   ```

### Palette Not Loading (Fallback Used)

If you see a warning about fallback colors:

```lua
-- Warning: hc_black: Could not load central palette, using inline colors
```

Fix:
```bash
# Verify palette exists
ls ~/.config/themes/hc_black/palette/colors.lua

# If missing, run
~/.config/themes/hc_black/scripts/install.sh
```

### Tree-sitter Not Working

1. **Install Tree-sitter:**
   ```vim
   :TSInstall <language>
   " Example: :TSInstall javascript python lua
   ```

2. **Check Tree-sitter status:**
   ```vim
   :checkhealth nvim-treesitter
   ```

## Requirements

- **Neovim**: 0.8+ (0.9+ for LSP semantic tokens)
- **Terminal**: True color (24-bit) support
- **Optional**: Tree-sitter parsers for enhanced highlighting
- **Optional**: LSP servers for semantic tokens

## Testing True Color

Test if your terminal supports true colors:

```bash
# In bash/zsh
printf "\x1b[38;2;255;100;0mTRUECOLOR\x1b[0m\n"
```

If you see orange "TRUECOLOR" text, true colors are supported.

## Palette Integration

This colorscheme loads colors from:
```
~/.config/themes/hc_black/palette/colors.lua
```

If the palette file is not found, it falls back to inline colors (same values).

To ensure consistency across all tools, always use the centralized palette.

## Version

Current port version: 1.0.0

Compatible with hc_black theme version: 1.0.0+

## Related

- [Main Theme Documentation](../../README.md)
- [Color Palette Reference](../../palette/README.md)
- [tmux Port](../tmux/README.md)
- [Contributing Guide](../../docs/CONTRIBUTING.md)

## Contributing

To contribute improvements:
1. Edit `ports/neovim/hc_black.lua`
2. Test thoroughly with multiple languages
3. Run validation: `../../scripts/validate.sh`
4. Submit pull request with changes

See [Contributing Guide](../../docs/CONTRIBUTING.md) for details.

## License

MIT License - See main repository for details.

## Credits

Based on VSCode's Dark High Contrast theme, adapted for Neovim with enhancements for Tree-sitter and LSP integration.

---

**Enjoy maximum contrast and readability!** 🎨
