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
export HC_BG="#000000"
export HC_FG="#FFFFFF"

# Syntax colors
export HC_COMMENT="#7ca668"
export HC_BLUE="#569cd6"
export HC_CYAN="#4EC9B0"
export HC_YELLOW="#DCDCAA"
export HC_PURPLE="#C586C0"
export HC_ORANGE="#ce9178"
export HC_LIGHT_BLUE="#9cdcfe"
export HC_LIGHT_GREEN="#b5cea8"
export HC_RED="#f44747"
export HC_DARK_RED="#d16969"
export HC_LIGHT_ORANGE="#d7ba7d"
export HC_MAGENTA="#b46695"

# UI colors
export HC_GRAY="#7c7c7c"
export HC_DARK_GRAY="#808080"
export HC_LIGHT_GRAY="#d4d4d4"
export HC_SELECTION="#264F78"
export HC_VISUAL="#008000"
export HC_INDENT_GUIDE="#404040"
export HC_CURSOR_LINE="#0a0a0a"
export HC_COLOR_COLUMN="#1a1a1a"
export HC_PMENU_BG="#1a1a1a"
export HC_STATUSLINE_BG="#1a1a1a"

# Git colors
export HC_GIT_ADD="#b5cea8"
export HC_GIT_CHANGE="#569cd6"
export HC_GIT_DELETE="#f44747"

# Diagnostic colors
export HC_ERROR="#f44747"
export HC_WARN="#ce9178"
export HC_INFO="#9cdcfe"
export HC_HINT="#4EC9B0"
export HC_OK="#b5cea8"

# Terminal ANSI colors (normal)
export HC_TERMINAL_BLACK="#000000"
export HC_TERMINAL_RED="#f44747"
export HC_TERMINAL_GREEN="#7ca668"
export HC_TERMINAL_YELLOW="#DCDCAA"
export HC_TERMINAL_BLUE="#569cd6"
export HC_TERMINAL_MAGENTA="#C586C0"
export HC_TERMINAL_CYAN="#4EC9B0"
export HC_TERMINAL_WHITE="#FFFFFF"

# Terminal ANSI colors (bright)
export HC_TERMINAL_BRIGHT_BLACK="#808080"
export HC_TERMINAL_BRIGHT_RED="#f44747"
export HC_TERMINAL_BRIGHT_GREEN="#b5cea8"
export HC_TERMINAL_BRIGHT_YELLOW="#DCDCAA"
export HC_TERMINAL_BRIGHT_BLUE="#9cdcfe"
export HC_TERMINAL_BRIGHT_MAGENTA="#C586C0"
export HC_TERMINAL_BRIGHT_CYAN="#4EC9B0"
export HC_TERMINAL_BRIGHT_WHITE="#FFFFFF"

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
