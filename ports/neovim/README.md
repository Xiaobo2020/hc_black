# hc_black Neovim Colorscheme

A high-contrast Neovim colorscheme based on VSCode's Dark High Contrast theme, featuring pure black backgrounds, vibrant syntax colors, and comprehensive Tree-sitter support. Now with full **LazyVim** compatibility!

## ✨ Features

- **Pure Black Background** (#000000) for maximum contrast and readability
- **Pure White Foreground** (#FFFFFF) for clear text
- **LazyVim Compatible** - Full integration with lazy.nvim plugin manager
- **Modular Architecture** - Clean, maintainable plugin structure
- **Configurable** - Extensive customization options
- **Full Tree-sitter Support** - Modern syntax highlighting with all @-prefixed groups
- **LSP Semantic Tokens** - Enhanced highlighting for LSP-aware language servers
- **LSP Diagnostics** - Clear error, warning, info, and hint messages
- **Plugin Integrations**:
  - Telescope (fuzzy finder)
  - Neo-tree (file explorer)
  - WhichKey (keybinding help)
  - Git Signs (git gutter indicators)
  - Indent Blankline (indentation guides)
  - nvim-cmp (completion)
  - nvim-notify (notifications)
  - lualine (statusline)
  - bufferline (buffer tabs)
- **Terminal Colors** - 16 ANSI colors for integrated terminal
- **Centralized Palette** - Sources colors from `palette/colors.lua`

## 📦 Installation

### For LazyVim Users (Recommended)

Create or edit `~/.config/nvim/lua/plugins/colorscheme.lua`:

```lua
return {
  -- Configure hc_black
  {
    "hc_black",
    dir = "~/.config/themes/hc_black/ports/neovim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = false,
      styles = {
        comments = { italic = true },
        keywords = { bold = false },
      },
    },
    config = function(_, opts)
      require("hc_black").setup(opts)
      vim.cmd("colorscheme hc_black")
    end,
  },

  -- Set as LazyVim default
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "hc_black",
    },
  },
}
```

### For Standard Neovim with lazy.nvim

Add to your lazy.nvim plugin list:

```lua
{
  "hc_black",
  dir = "~/.config/themes/hc_black/ports/neovim",
  lazy = false,
  priority = 1000,
  config = function()
    require("hc_black").setup({
      transparent = false,
    })
    vim.cmd("colorscheme hc_black")
  end,
}
```

### Traditional Installation (Without Plugin Manager)

```bash
# Copy colorscheme files to Neovim
mkdir -p ~/.config/nvim/colors
mkdir -p ~/.config/nvim/lua

cp -r ~/.config/themes/hc_black/ports/neovim/colors ~/.config/nvim/
cp -r ~/.config/themes/hc_black/ports/neovim/lua/hc_black ~/.config/nvim/lua/
```

Then in your `init.lua`:

```lua
vim.cmd("colorscheme hc_black")
```

## ⚙️ Configuration

### Available Options

```lua
require("hc_black").setup({
  -- Transparency
  transparent = false,          -- Transparent background
  transparent_sidebar = false,  -- Transparent sidebars (NeoTree, etc.)

  -- Style customization
  styles = {
    comments = { italic = true },
    keywords = { bold = false },
    functions = { bold = false },
    variables = {},
    conditionals = {},
    constants = {},
    strings = {},
  },

  -- Terminal colors
  terminal_colors = true,

  -- Plugin integrations (all enabled by default)
  integrations = {
    telescope = true,
    neo_tree = true,
    gitsigns = true,
    which_key = true,
    indent_blankline = true,
    treesitter = true,
    lsp = true,
    cmp = true,
    notify = true,
    lualine = true,
    bufferline = true,
  },

  -- Color overrides
  colors = {
    -- Override specific colors
    -- bg = "#000000",
    -- fg = "#FFFFFF",
    -- blue = "#569cd6",
  },

  -- Highlight group overrides
  overrides = function(colors)
    return {
      -- Example: Change comment color
      -- Comment = { fg = colors.blue, italic = true },
    }
  end,

  -- Custom highlight groups
  custom = function(colors)
    return {
      -- Add custom highlight groups
    }
  end,
})
```

### Configuration Examples

#### Transparent Background

```lua
require("hc_black").setup({
  transparent = true,
  transparent_sidebar = true,
})
```

#### Custom Styles

```lua
require("hc_black").setup({
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
    functions = { bold = true, italic = true },
  },
})
```

#### Override Highlight Groups

```lua
require("hc_black").setup({
  overrides = function(colors)
    return {
      Comment = { fg = colors.cyan, italic = true },
      ["@function"] = { fg = colors.purple, bold = true },
    }
  end,
})
```

#### Disable Specific Integrations

```lua
require("hc_black").setup({
  integrations = {
    telescope = true,
    neo_tree = false,  -- Disable Neo-tree integration
  },
})
```

## 🎨 Plugin Integrations

### Lualine

The theme provides a custom lualine theme:

```lua
require("lualine").setup({
  options = {
    theme = require("hc_black").lualine(),
  },
})
```

Or in LazyVim's lualine configuration file:

```lua
return {
  "nvim-lualine/lualine.nvim",
  opts = {
    options = {
      theme = require("hc_black").lualine(),
    },
  },
}
```

### Bufferline

Get colors for bufferline configuration:

```lua
require("bufferline").setup({
  highlights = require("hc_black").bufferline(),
})
```

### Accessing Colors Programmatically

```lua
-- Get the color palette
local colors = require("hc_black").colors()
print(colors.blue)  -- #569cd6

-- Get statusline colors
local sl_colors = require("hc_black").statusline_colors()
```

## 🔧 Commands

The plugin provides several user commands:

- `:HcBlackReload` - Reload the colorscheme from disk
- `:HcBlackColors` - Display the color palette
- `:HcBlackConfig` - Display current configuration

## 📚 API Reference

### `require("hc_black").setup(opts)`

Initialize the colorscheme with configuration options.

### `require("hc_black").load()`

Load and apply the colorscheme. Called automatically by `:colorscheme hc_black`.

### `require("hc_black").colors()`

Returns the color palette table.

### `require("hc_black").statusline_colors()`

Returns colors formatted for statusline plugins.

### `require("hc_black").lualine()`

Returns a complete lualine theme configuration.

### `require("hc_black").bufferline()`

Returns colors for bufferline configuration.

### `require("hc_black").reload()`

Reload the colorscheme from disk (useful after palette changes).

### `require("hc_black").get_config()`

Returns the current configuration.

## 🎯 Syntax Highlighting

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

| Group                | Color                 | Usage                      |
| -------------------- | --------------------- | -------------------------- |
| @comment             | Green (#7ca668)       | Comments                   |
| @function            | Yellow (#DCDCAA)      | Function names             |
| @function.call       | Yellow (#DCDCAA)      | Function calls             |
| @keyword             | Blue (#569cd6)        | Language keywords          |
| @keyword.return      | Purple (#C586C0)      | Return statements          |
| @keyword.conditional | Purple (#C586C0)      | If/else/switch             |
| @variable            | Light Blue (#9cdcfe)  | Variables                  |
| @variable.builtin    | Blue (#569cd6)        | Built-in variables         |
| @type                | Cyan (#4EC9B0)        | Type definitions           |
| @string              | Orange (#ce9178)      | String literals            |
| @number              | Light Green (#b5cea8) | Numeric literals           |
| @operator            | Gray (#d4d4d4)        | Operators (+, -, \*, etc.) |
| @punctuation         | White (#FFFFFF)       | Delimiters                 |

### LSP Integration

#### Semantic Tokens

Requires Neovim 0.9+ and LSP server with semantic tokens support.

#### Diagnostics

| Level | Color                | Style     |
| ----- | -------------------- | --------- |
| Error | Red (#f44747)        | Undercurl |
| Warn  | Orange (#ce9178)     | Undercurl |
| Info  | Light Blue (#9cdcfe) | Undercurl |
| Hint  | Cyan (#4EC9B0)       | Undercurl |

## 🎨 Color Reference

Complete color palette:

| Color Name  | Hex     | RGB           | Usage               |
| ----------- | ------- | ------------- | ------------------- |
| Background  | #000000 | 0, 0, 0       | Main background     |
| Foreground  | #FFFFFF | 255, 255, 255 | Main text           |
| Comment     | #7ca668 | 124, 166, 104 | Comments            |
| Blue        | #569cd6 | 86, 156, 214  | Keywords, types     |
| Cyan        | #4EC9B0 | 78, 201, 176  | Classes, namespaces |
| Yellow      | #DCDCAA | 220, 220, 170 | Functions           |
| Purple      | #C586C0 | 197, 134, 192 | Control flow        |
| Orange      | #ce9178 | 206, 145, 120 | Strings             |
| Light Blue  | #9cdcfe | 156, 220, 254 | Variables           |
| Light Green | #b5cea8 | 181, 206, 168 | Numbers             |
| Red         | #f44747 | 244, 71, 71   | Errors              |

## 🔍 Troubleshooting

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

### Theme Not Loading in LazyVim

1. **Check plugin configuration:**

   ```vim
   :Lazy
   " Look for hc_black in the list
   ```

2. **Check for errors:**

   ```vim
   :messages
   ```

3. **Force reload:**
   ```vim
   :Lazy reload hc_black
   :colorscheme hc_black
   ```

### Palette Not Loading

If you see warnings about palette loading:

```bash
# Verify palette exists
ls ~/.config/themes/hc_black/palette/colors.lua

# If missing, regenerate
~/.config/themes/hc_black/scripts/generate.sh
```

## 🆙 Migrating from v1.x

If you're upgrading from the old standalone colorscheme:

### Old Way (v1.x)

```lua
vim.cmd("colorscheme hc_black")
```

### New Way (v2.x - LazyVim)

```lua
-- In lua/plugins/colorscheme.lua
return {
  {
    "hc_black",
    dir = "~/.config/themes/hc_black/ports/neovim",
    lazy = false,
    priority = 1000,
    config = function()
      require("hc_black").setup()
      vim.cmd("colorscheme hc_black")
    end,
  },
}
```

The traditional `:colorscheme hc_black` still works for backward compatibility!

## 📋 Requirements

- **Neovim**: 0.8+ (0.9+ for LSP semantic tokens)
- **Terminal**: True color (24-bit) support
- **Optional**: Tree-sitter parsers for enhanced highlighting
- **Optional**: LSP servers for semantic tokens
- **Optional**: lazy.nvim for plugin management

## 🔗 Related

- [Main Theme Documentation](../../README.md)
- [Color Palette Reference](../../palette/README.md)
- [tmux Port](../tmux/README.md)
- [Contributing Guide](../../docs/CONTRIBUTING.md)

## 🤝 Contributing

To contribute improvements:

1. Edit files in `ports/neovim/lua/hc_black/`
2. Test thoroughly with multiple languages
3. Run validation: `../../scripts/validate.sh`
4. Submit pull request with changes

See [Contributing Guide](../../docs/CONTRIBUTING.md) for details.

## 📄 License

MIT License - See main repository for details.

## 💝 Credits

Based on VSCode's Dark High Contrast theme, adapted for Neovim with enhancements for Tree-sitter, LSP integration, and LazyVim compatibility.

---

**Version**: 2.0.0 (LazyVim Compatible)

**Enjoy maximum contrast and readability!** 🎨
