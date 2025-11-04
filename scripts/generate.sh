#!/usr/bin/env bash
# ========================================================================
# generate.sh - Regenerate color exports from colors.json
# ========================================================================
# This script reads the master colors.json file and generates:
# - colors.lua (for Neovim and Lua tools)
# - colors.sh (for tmux, zsh, bash scripts)
# ========================================================================

set -e  # Exit on error

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
PALETTE_DIR="$PROJECT_ROOT/palette"

# Check if jq is available
if ! command -v jq &> /dev/null; then
    echo "Error: jq is required but not installed."
    echo "Install with: brew install jq (macOS) or apt-get install jq (Linux)"
    exit 1
fi

# Check if colors.json exists
if [ ! -f "$PALETTE_DIR/colors.json" ]; then
    echo "Error: colors.json not found at $PALETTE_DIR/colors.json"
    exit 1
fi

echo "Generating color exports from colors.json..."
echo ""

# ========================================================================
# Generate colors.lua
# ========================================================================

echo "Generating colors.lua..."

cat > "$PALETTE_DIR/colors.lua" << 'LUA_HEADER'
-- ========================================================================
-- hc_black Color Palette - Lua Export
-- Auto-generated from colors.json
-- Version: 1.0.0
-- ========================================================================
--
-- This file provides a Lua table with all colors from the hc_black palette.
-- Use this in Neovim colorschemes and plugins.
--
-- Usage:
--   local colors = require('themes.hc_black.palette.colors')
--   vim.api.nvim_set_hl(0, 'Comment', { fg = colors.comment })
-- ========================================================================

return {
  -- Metadata
  name = "hc_black",
  display_name = "High Contrast Black",
  version = "1.0.0",

  -- Base colors
LUA_HEADER

# Extract and format colors for Lua
jq -r '
  .colors.base | to_entries[] | 
  "  \(.key) = \"\(.value.hex)\","
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.lua"

echo "" >> "$PALETTE_DIR/colors.lua"
echo "  -- Syntax colors" >> "$PALETTE_DIR/colors.lua"

jq -r '
  .colors.syntax | to_entries[] | 
  "  \(.key) = \"\(.value.hex)\","
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.lua"

echo "" >> "$PALETTE_DIR/colors.lua"
echo "  -- UI colors" >> "$PALETTE_DIR/colors.lua"

jq -r '
  .colors.ui | to_entries[] | 
  "  \(.key) = \"\(.value.hex)\","
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.lua"

echo "" >> "$PALETTE_DIR/colors.lua"
echo "  -- Git colors" >> "$PALETTE_DIR/colors.lua"

jq -r '
  .colors.git | to_entries[] | 
  "  \(.key) = \"\(.value.hex)\","
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.lua"

echo "" >> "$PALETTE_DIR/colors.lua"
echo "  -- Diagnostic colors" >> "$PALETTE_DIR/colors.lua"

jq -r '
  .colors.diagnostic | to_entries[] | 
  "  \(.key) = \"\(.value.hex)\","
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.lua"

echo "" >> "$PALETTE_DIR/colors.lua"
echo "  -- Terminal ANSI colors (normal)" >> "$PALETTE_DIR/colors.lua"

jq -r '
  .colors.terminal.normal | to_entries[] | 
  "  terminal_\(.key) = \"\(.value.hex)\","
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.lua"

echo "" >> "$PALETTE_DIR/colors.lua"
echo "  -- Terminal ANSI colors (bright)" >> "$PALETTE_DIR/colors.lua"

jq -r '
  .colors.terminal.bright | to_entries[] | 
  "  terminal_bright_\(.key) = \"\(.value.hex)\","
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.lua"

echo "" >> "$PALETTE_DIR/colors.lua"
echo '  -- Special' >> "$PALETTE_DIR/colors.lua"
echo '  none = "NONE",' >> "$PALETTE_DIR/colors.lua"
echo '}' >> "$PALETTE_DIR/colors.lua"
echo '' >> "$PALETTE_DIR/colors.lua"

echo "✓ Generated colors.lua"

# ========================================================================
# Generate colors.sh
# ========================================================================

echo "Generating colors.sh..."

cat > "$PALETTE_DIR/colors.sh" << 'SH_HEADER'
#!/usr/bin/env bash
# ========================================================================
# hc_black Color Palette - Shell Export
# Auto-generated from colors.json
# Version: 1.0.0
# ========================================================================
#
# This file provides shell environment variables with all colors from
# the hc_black palette. Use this in tmux themes, zsh themes, and shell
# scripts.
#
# Usage:
#   source ~/.config/themes/hc_black/palette/colors.sh
#   echo "Blue color: $HC_BLUE"
#
# Or in tmux.conf:
#   run-shell "~/.config/themes/hc_black/palette/colors.sh"
#   set -g status-style "fg=$HC_FG,bg=$HC_BG"
# ========================================================================

# Metadata
export HC_NAME="hc_black"
export HC_DISPLAY_NAME="High Contrast Black"
export HC_VERSION="1.0.0"

# Base colors
SH_HEADER

# Extract and format colors for Shell
jq -r '
  .colors.base | to_entries[] | 
  "export HC_\(.key | ascii_upcase)=\"\(.value.hex)\""
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.sh"

echo "" >> "$PALETTE_DIR/colors.sh"
echo "# Syntax colors" >> "$PALETTE_DIR/colors.sh"

jq -r '
  .colors.syntax | to_entries[] | 
  "export HC_\(.key | ascii_upcase)=\"\(.value.hex)\""
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.sh"

echo "" >> "$PALETTE_DIR/colors.sh"
echo "# UI colors" >> "$PALETTE_DIR/colors.sh"

jq -r '
  .colors.ui | to_entries[] | 
  "export HC_\(.key | ascii_upcase)=\"\(.value.hex)\""
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.sh"

echo "" >> "$PALETTE_DIR/colors.sh"
echo "# Git colors" >> "$PALETTE_DIR/colors.sh"

jq -r '
  .colors.git | to_entries[] | 
  "export HC_\(.key | ascii_upcase)=\"\(.value.hex)\""
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.sh"

echo "" >> "$PALETTE_DIR/colors.sh"
echo "# Diagnostic colors" >> "$PALETTE_DIR/colors.sh"

jq -r '
  .colors.diagnostic | to_entries[] | 
  "export HC_\(.key | ascii_upcase)=\"\(.value.hex)\""
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.sh"

echo "" >> "$PALETTE_DIR/colors.sh"
echo "# Terminal ANSI colors (normal)" >> "$PALETTE_DIR/colors.sh"

jq -r '
  .colors.terminal.normal | to_entries[] | 
  "export HC_TERMINAL_\(.key | ascii_upcase)=\"\(.value.hex)\""
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.sh"

echo "" >> "$PALETTE_DIR/colors.sh"
echo "# Terminal ANSI colors (bright)" >> "$PALETTE_DIR/colors.sh"

jq -r '
  .colors.terminal.bright | to_entries[] | 
  "export HC_TERMINAL_BRIGHT_\(.key | ascii_upcase)=\"\(.value.hex)\""
' "$PALETTE_DIR/colors.json" >> "$PALETTE_DIR/colors.sh"

cat >> "$PALETTE_DIR/colors.sh" << 'SH_FOOTER'

# ========================================================================
# Legacy aliases (for backward compatibility)
# ========================================================================

# Short aliases without HC_ prefix (use with caution to avoid conflicts)
alias_bg="$HC_BG"
alias_fg="$HC_FG"
alias_blue="$HC_BLUE"
alias_cyan="$HC_CYAN"
alias_yellow="$HC_YELLOW"
alias_purple="$HC_PURPLE"
alias_orange="$HC_ORANGE"
alias_red="$HC_RED"
alias_green="$HC_COMMENT"

# ========================================================================
# Helper functions
# ========================================================================

# Print all colors with their values
hc_black_show_colors() {
  echo "=== hc_black Color Palette ==="
  echo "Version: $HC_VERSION"
  echo ""
  echo "Base Colors:"
  echo "  Background: $HC_BG"
  echo "  Foreground: $HC_FG"
  echo ""
  echo "Syntax Colors:"
  echo "  Comment:     $HC_COMMENT"
  echo "  Blue:        $HC_BLUE"
  echo "  Cyan:        $HC_CYAN"
  echo "  Yellow:      $HC_YELLOW"
  echo "  Purple:      $HC_PURPLE"
  echo "  Orange:      $HC_ORANGE"
  echo "  Light Blue:  $HC_LIGHT_BLUE"
  echo "  Light Green: $HC_LIGHT_GREEN"
  echo "  Red:         $HC_RED"
  echo ""
  echo "UI Colors:"
  echo "  Gray:       $HC_GRAY"
  echo "  Dark Gray:  $HC_DARK_GRAY"
  echo "  Light Gray: $HC_LIGHT_GRAY"
  echo "  Selection:  $HC_SELECTION"
  echo ""
}

# Export function for use in shell
export -f hc_black_show_colors

# ========================================================================

SH_FOOTER

chmod +x "$PALETTE_DIR/colors.sh"

echo "✓ Generated colors.sh"
echo ""
echo "Done! Generated files:"
echo "  - $PALETTE_DIR/colors.lua"
echo "  - $PALETTE_DIR/colors.sh"
echo ""
echo "Note: This is a placeholder script. The actual palette files"
echo "      are already manually created and optimized."
echo "      Future versions will use this script for regeneration."

