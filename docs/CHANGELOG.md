# Changelog

All notable changes to the hc_black theme will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Planned
- Additional terminal emulator themes (Alacritty, Kitty, WezTerm)
- VSCode extension package
- Zsh theme with syntax highlighting
- Vim (classic) port
- Bash prompt theme
- Web-based palette viewer
- CI/CD automated testing
- Color contrast validator

## [1.0.0] - 2025-11-04

### Added

#### Core Features
- Centralized color palette system with single source of truth
- Master palette definition in `palette/colors.json`
- Automatic exports to Lua (`colors.lua`) and Shell (`colors.sh`)
- Modular port system for easy tool integration

#### Ports
- **Neovim Port**
  - Full colorscheme with 294 lines of highlighting
  - Complete Tree-sitter support (@-prefixed groups)
  - LSP semantic tokens support
  - LSP diagnostics (Error, Warn, Info, Hint)
  - Plugin integrations:
    - Telescope (fuzzy finder)
    - Neo-tree (file explorer)
    - WhichKey (keybinding help)
    - Git Signs (git gutter)
    - Indent Blankline (indentation guides)
  - Terminal color support (16 ANSI colors)
  - Pure black background (#000000)
  - Pure white foreground (#FFFFFF)

- **tmux Port**
  - Powerline-style status bar with arrow separators
  - Blue accent color (#569cd6) for active windows
  - White active pane borders for maximum visibility
  - Support for Nerd Font icons
  - ASCII fallback for non-Powerline fonts
  - True color (24-bit) support
  - Customizable status bar components
  - Clock mode styling
  - Copy mode / visual mode styling
  - Message and command prompt styling
  - Optional pane border titles (tmux 3.2+)

#### Automation Scripts
- `generate.sh` - Regenerate color exports from colors.json
- `install.sh` - Automated installation for all ports
- `sync.sh` - Sync palette changes to installed locations
- `validate.sh` - Comprehensive validation and consistency checks

#### Documentation
- Main README with quick start and features
- Detailed palette documentation with color tables
- Per-port README files (Neovim, tmux)
- Contributing guidelines
- Port template for new tool integrations
- Changelog (this file)

#### Color Palette
- 13 semantic syntax colors
- 10 UI/interface colors
- 3 git status colors
- 5 diagnostic colors
- 16 terminal ANSI colors (normal + bright)
- Complete HSL, RGB, and Hex definitions
- WCAG AAA contrast ratios for text

### Colors Added
- **Base**: bg (#000000), fg (#FFFFFF)
- **Syntax**: comment (#7ca668), blue (#569cd6), cyan (#4EC9B0), yellow (#DCDCAA), purple (#C586C0), orange (#ce9178), light_blue (#9cdcfe), light_green (#b5cea8), red (#f44747), dark_red (#d16969), light_orange (#d7ba7d), magenta (#b46695)
- **UI**: gray (#7c7c7c), dark_gray (#808080), light_gray (#d4d4d4), selection (#264F78), visual (#008000), indent_guide (#404040), cursor_line (#0a0a0a), color_column (#1a1a1a), pmenu_bg (#1a1a1a), statusline_bg (#1a1a1a)
- **Git**: add (#b5cea8), change (#569cd6), delete (#f44747)
- **Diagnostic**: error (#f44747), warn (#ce9178), info (#9cdcfe), hint (#4EC9B0), ok (#b5cea8)

### Project Structure
```
~/.config/themes/hc_black/
├── palette/              # Color definitions
├── ports/               # Tool implementations
│   ├── neovim/
│   └── tmux/
├── scripts/             # Automation
├── docs/                # Documentation
├── templates/           # Port templates
├── LICENSE
├── VERSION
└── README.md
```

### Technical Details
- Lua-based palette loading with fallback support
- Shell-based palette loading with environment variables
- Dynamic path resolution for flexible installation
- Backup creation for safe upgrades
- Comprehensive error handling in scripts
- Cross-platform support (macOS and Linux)

### Design Decisions
- Pure black (#000000) background for maximum contrast
- Inspired by VSCode Dark High Contrast theme
- Semantic color roles for consistency
- Centralized palette to eliminate duplication
- Modular ports for easy extensibility
- Professional documentation structure
- MIT License for open source

## [0.0.0] - Development

### Pre-release Development
- Initial VSCode theme adaptation
- Color palette extraction
- Neovim syntax highlighting research
- tmux theme prototyping
- Project structure planning

---

## Versioning Scheme

### Version Format: MAJOR.MINOR.PATCH

- **MAJOR**: Breaking changes (incompatible API/config changes)
- **MINOR**: New features (backward-compatible)
- **PATCH**: Bug fixes (backward-compatible)

### Change Categories

- **Added**: New features
- **Changed**: Changes to existing functionality
- **Deprecated**: Features marked for removal
- **Removed**: Removed features
- **Fixed**: Bug fixes
- **Security**: Security vulnerability fixes

## Links

- [Keep a Changelog](https://keepachangelog.com/)
- [Semantic Versioning](https://semver.org/)

[Unreleased]: https://github.com/yourusername/hc_black/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/yourusername/hc_black/releases/tag/v1.0.0
