# hc_black Quick Start Guide

Get up and running with hc_black in minutes!

## 🚀 30-Second Setup (LazyVim)

1. **Create config file**: `~/.config/nvim/lua/plugins/colorscheme.lua`

2. **Add configuration**:
```lua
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
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "hc_black" },
  },
}
```

3. **Restart Neovim** - Done! ✨

## 📦 Installation

```bash
~/.config/themes/hc_black/scripts/install.sh
```

## ⚙️ Basic Configuration

### Transparent Background
```lua
require("hc_black").setup({
  transparent = true,
})
```

### Custom Styles
```lua
require("hc_black").setup({
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
  },
})
```

### Override Colors
```lua
require("hc_black").setup({
  overrides = function(colors)
    return {
      Comment = { fg = colors.cyan, italic = true },
    }
  end,
})
```

## 🎨 Lualine Integration

```lua
-- In your lualine config
require("lualine").setup({
  options = {
    theme = require("hc_black").lualine(),
  },
})
```

## 🔧 Commands

| Command | Description |
|---------|-------------|
| `:colorscheme hc_black` | Load theme |
| `:HcBlackReload` | Reload from disk |
| `:HcBlackColors` | Show color palette |
| `:HcBlackConfig` | Show configuration |

## 🆘 Troubleshooting

### Theme not loading?
```vim
:messages  " Check for errors
```

### Colors look wrong?
```lua
vim.opt.termguicolors = true  " Enable true colors
```

### Need help?
- Read the [README](README.md)
- Check [MIGRATION.md](MIGRATION.md)
- See [examples/](examples/)

## 📚 Learn More

- **Full Documentation**: [README.md](README.md)
- **Configuration Options**: [README.md#configuration](README.md#⚙️-configuration)
- **Plugin Integrations**: [README.md#plugin-integrations](README.md#🎨-plugin-integrations)
- **Migration Guide**: [MIGRATION.md](MIGRATION.md)

---

**Enjoy hc_black!** 🎨 Maximum contrast, maximum productivity.

