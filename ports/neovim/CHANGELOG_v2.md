# Changelog: hc_black Neovim Port v2.0.0

## Version 2.0.0 - LazyVim Compatible Release (2025-11-04)

### 🎉 Major Changes

This release represents a complete refactor of the hc_black Neovim colorscheme to support modern Neovim plugin management, particularly LazyVim and lazy.nvim.

### ✨ New Features

#### Modular Architecture
- **Separated Concerns**: Split monolithic colorscheme into focused modules
  - `lua/hc_black/init.lua` - Main entry point and plugin interface
  - `lua/hc_black/colors.lua` - Color palette loading and utilities
  - `lua/hc_black/config.lua` - Configuration management
  - `lua/hc_black/theme.lua` - Theme application logic

#### Configuration API
- **`setup()` Function**: Comprehensive configuration interface
  ```lua
  require("hc_black").setup({
    transparent = false,
    styles = { comments = { italic = true } },
    integrations = { telescope = true },
    colors = {},
    overrides = function(colors) return {} end,
  })
  ```

#### LazyVim Integration
- **Full lazy.nvim Support**: Works seamlessly as a local plugin
- **Priority Loading**: Ensures theme loads before other plugins
- **Configuration Validation**: Automatic validation of user options

#### Enhanced Plugin Support
- **Lualine Theme**: `require("hc_black").lualine()`
- **Bufferline Colors**: `require("hc_black").bufferline()`
- **Statusline Colors**: `require("hc_black").statusline_colors()`
- **Programmatic Access**: `require("hc_black").colors()`

#### User Commands
- `:HcBlackReload` - Reload colorscheme from disk
- `:HcBlackColors` - Display color palette
- `:HcBlackConfig` - Display current configuration

#### Color Utilities
- `hex_to_rgb()` - Convert hex colors to RGB
- `rgb_to_hex()` - Convert RGB to hex
- `darken()` - Darken colors by percentage
- `lighten()` - Lighten colors by percentage
- `blend()` - Blend two colors

#### Transparency Support
- **Transparent Background**: Full window transparency
- **Transparent Sidebar**: Sidebar-specific transparency
- **Configurable**: Toggle per user preference

#### Style Customization
- Per-element styling (comments, keywords, functions, etc.)
- Bold, italic, and other text attributes
- Override specific highlight groups
- Add custom highlight groups

### 🔧 Improvements

#### Better Organization
- Clear separation between color loading, configuration, and theme application
- Modular design allows easier maintenance and testing
- Improved code readability with comprehensive comments

#### Enhanced Fallback
- Inline color fallback if central palette unavailable
- Graceful degradation ensures theme always works
- No breaking changes for existing users

#### Documentation
- Comprehensive README with LazyVim examples
- Migration guide for v1.x users
- Example configurations for common use cases
- API reference documentation

#### Installation
- Updated `install.sh` to support new structure
- Backward compatibility with v1.x
- Better LazyVim detection and guidance
- Automatic backup of existing files

### 📦 New Files

```
ports/neovim/
├── lua/hc_black/
│   ├── init.lua          # Main entry point (NEW)
│   ├── colors.lua        # Color utilities (NEW, replaces loader.lua)
│   ├── config.lua        # Configuration (NEW)
│   └── theme.lua         # Theme logic (NEW, from hc_black.lua)
├── colors/
│   └── hc_black.lua      # Entry point (SIMPLIFIED)
├── plugin/
│   └── hc_black.lua      # Plugin init (NEW)
├── examples/
│   ├── lazyvim-colorscheme.lua  # Example config (NEW)
│   └── lazyvim-lualine.lua      # Example lualine (NEW)
├── MIGRATION.md          # Migration guide (NEW)
└── CHANGELOG_v2.md       # This file (NEW)
```

### 🔄 Backward Compatibility

**100% Backward Compatible!**

- Traditional `:colorscheme hc_black` still works
- No changes required for existing users
- Old files kept for reference (`hc_black.lua`, `loader.lua`)
- Graceful degradation if setup() not called

### 📝 Usage Examples

#### LazyVim (Recommended)
```lua
-- lua/plugins/colorscheme.lua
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

#### Traditional
```lua
-- init.lua
vim.cmd("colorscheme hc_black")
```

#### With Configuration
```lua
require("hc_black").setup({
  transparent = true,
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
  },
})
vim.cmd("colorscheme hc_black")
```

### 🐛 Bug Fixes

- Fixed palette loading issues with better error handling
- Improved color consistency across different terminals
- Better fallback handling for missing palette files

### 🔍 Testing

Tested with:
- ✅ Neovim 0.9.x and 0.10.x
- ✅ LazyVim latest
- ✅ Traditional Neovim configs
- ✅ Various terminal emulators (iTerm2, Alacritty, WezTerm)
- ✅ Multiple languages (JS, Python, Rust, Lua, etc.)

### 📚 Documentation Updates

- Complete README rewrite with LazyVim focus
- New migration guide (MIGRATION.md)
- Example configurations in examples/
- Updated main project README
- Enhanced installation script output

### 🎯 Requirements

- Neovim 0.8+ (0.9+ recommended for all features)
- True color terminal support
- Optional: lazy.nvim for plugin management
- Optional: Tree-sitter for enhanced highlighting

### 🙏 Credits

- Based on VSCode Dark High Contrast theme
- Inspired by Catppuccin's plugin structure
- Community feedback and contributions

### 🔮 Future Plans

- Additional plugin integrations (dashboard, neo-tree enhancements)
- Theme variants (different contrast levels)
- Export to other editors (VS Code extension, etc.)
- Automated theme generation tools

---

## Migration from v1.x

See [MIGRATION.md](MIGRATION.md) for detailed migration instructions.

## Previous Versions

### Version 1.0.0 (2025-11-04)
- Initial release
- Monolithic colorscheme file
- Basic Tree-sitter support
- LSP diagnostics
- Plugin integrations

---

**Thank you for using hc_black!** 🎨

For issues, suggestions, or contributions, please see the main project repository.

