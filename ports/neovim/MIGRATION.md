# Migration Guide: hc_black v1.x to v2.x

This guide helps you migrate from the standalone colorscheme (v1.x) to the LazyVim-compatible plugin structure (v2.x).

## What's New in v2.x

- **LazyVim Compatible**: Full integration with lazy.nvim plugin manager
- **Modular Architecture**: Clean separation of concerns (colors, config, theme)
- **Configuration API**: Extensive customization options via `setup()`
- **Plugin Integrations**: Built-in support for lualine, bufferline, and more
- **User Commands**: `:HcBlackReload`, `:HcBlackColors`, `:HcBlackConfig`
- **Backward Compatible**: Traditional `:colorscheme hc_black` still works

## File Structure Changes

### v1.x Structure
```
ports/neovim/
├── hc_black.lua          # Monolithic colorscheme file
├── loader.lua            # Palette loader
└── README.md
```

### v2.x Structure
```
ports/neovim/
├── lua/
│   └── hc_black/
│       ├── init.lua      # Main entry point with setup()
│       ├── theme.lua     # Theme logic (from hc_black.lua)
│       ├── colors.lua    # Color loading & utilities
│       └── config.lua    # Configuration management
├── colors/
│   └── hc_black.lua      # Colorscheme entry point
├── plugin/
│   └── hc_black.lua      # Plugin initialization
├── hc_black.lua          # Legacy file (kept for reference)
├── loader.lua            # Legacy file (kept for reference)
└── README.md
```

## Migration Paths

### Option 1: LazyVim Users (Recommended)

**Before (v1.x)**:
```lua
-- In init.lua or similar
vim.cmd("colorscheme hc_black")
```

**After (v2.x)**:
```lua
-- In ~/.config/nvim/lua/plugins/colorscheme.lua
return {
  {
    "hc_black",
    dir = "~/.config/themes/hc_black/ports/neovim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = false,
      styles = {
        comments = { italic = true },
      },
    },
    config = function(_, opts)
      require("hc_black").setup(opts)
      vim.cmd("colorscheme hc_black")
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "hc_black",
    },
  },
}
```

### Option 2: Traditional Neovim

**Before (v1.x)**:
```lua
vim.cmd("colorscheme hc_black")
```

**After (v2.x)** - Same! But you can now optionally configure:
```lua
require("hc_black").setup({
  transparent = false,
  styles = {
    comments = { italic = true },
  },
})
vim.cmd("colorscheme hc_black")
```

### Option 3: With lazy.nvim (Non-LazyVim)

```lua
-- In your plugin spec
{
  "hc_black",
  dir = "~/.config/themes/hc_black/ports/neovim",
  lazy = false,
  priority = 1000,
  config = function()
    require("hc_black").setup()
    vim.cmd("colorscheme hc_black")
  end,
}
```

## New Configuration Options

v2.x introduces extensive configuration options:

```lua
require("hc_black").setup({
  -- Transparency
  transparent = false,
  transparent_sidebar = false,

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

  -- Enable/disable plugin integrations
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

  -- Override colors
  colors = {
    -- bg = "#000000",
    -- blue = "#569cd6",
  },

  -- Override highlight groups
  overrides = function(colors)
    return {
      -- Comment = { fg = colors.cyan },
    }
  end,
})
```

## New Features

### User Commands

```vim
:HcBlackReload  " Reload theme from disk
:HcBlackColors  " Display color palette
:HcBlackConfig  " Display current configuration
```

### Lualine Integration

```lua
require("lualine").setup({
  options = {
    theme = require("hc_black").lualine(),
  },
})
```

### Bufferline Integration

```lua
require("bufferline").setup({
  highlights = require("hc_black").bufferline(),
})
```

### Programmatic Color Access

```lua
-- Get the color palette
local colors = require("hc_black").colors()
print(colors.blue)  -- #569cd6

-- Get statusline colors
local sl_colors = require("hc_black").statusline_colors()
```

## Reinstallation

After updating to v2.x, run the installation script:

```bash
~/.config/themes/hc_black/scripts/install.sh
```

This will:
1. Copy the new modular structure to `~/.config/nvim/lua/hc_black/`
2. Update the `colors/hc_black.lua` entry point
3. Install plugin initialization
4. Provide LazyVim configuration instructions

## Breaking Changes

**None!** The v2.x refactor is fully backward compatible. The traditional `:colorscheme hc_black` command still works exactly as before.

## Deprecations

While still functional, these patterns are considered legacy:

- **Legacy**: Directly copying `hc_black.lua` to `~/.config/nvim/colors/`
- **Modern**: Using the modular plugin structure with `require("hc_black").setup()`

## Troubleshooting

### Theme Not Loading

```vim
:messages  " Check for error messages
:Lazy      " If using lazy.nvim, check plugin status
```

### Colors Look Wrong

Ensure true color support is enabled:
```lua
vim.opt.termguicolors = true
```

### Palette Not Found

The theme falls back to inline colors if the central palette isn't found. This is normal and won't affect appearance.

### LazyVim Not Detecting Theme

Ensure the plugin configuration is in the correct file:
- `~/.config/nvim/lua/plugins/colorscheme.lua`

And that the `dir` path is correct:
- `dir = "~/.config/themes/hc_black/ports/neovim"`

## Getting Help

- Check the [README](README.md) for complete documentation
- Review [examples](README.md#configuration-examples) for common configurations
- See the main [project documentation](../../README.md)

## Version Compatibility

| Version | Structure | LazyVim | Backward Compatible |
|---------|-----------|---------|---------------------|
| v1.x    | Monolithic | No      | N/A                 |
| v2.x    | Modular    | Yes     | ✅ Yes              |

## Next Steps

1. Review the [README](README.md) for new features
2. Configure your setup using the new API
3. Explore plugin integrations (lualine, bufferline, etc.)
4. Customize colors and styles to your preference

---

**Welcome to hc_black v2.x!** Enjoy the improved modularity and LazyVim compatibility. 🎨

