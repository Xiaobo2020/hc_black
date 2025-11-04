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
  bg = "#000000",
  fg = "#FFFFFF",

  -- Syntax colors
  comment = "#7ca668",
  blue = "#569cd6",
  cyan = "#4EC9B0",
  yellow = "#DCDCAA",
  purple = "#C586C0",
  orange = "#ce9178",
  light_blue = "#9cdcfe",
  light_green = "#b5cea8",
  red = "#f44747",
  dark_red = "#d16969",
  light_orange = "#d7ba7d",
  magenta = "#b46695",

  -- UI colors
  gray = "#7c7c7c",
  dark_gray = "#808080",
  light_gray = "#d4d4d4",
  selection = "#264F78",
  visual = "#008000",
  indent_guide = "#404040",
  cursor_line = "#0a0a0a",
  color_column = "#1a1a1a",
  pmenu_bg = "#1a1a1a",
  statusline_bg = "#1a1a1a",

  -- Git colors
  git_add = "#b5cea8",
  git_change = "#569cd6",
  git_delete = "#f44747",

  -- Diagnostic colors
  error = "#f44747",
  warn = "#ce9178",
  info = "#9cdcfe",
  hint = "#4EC9B0",
  ok = "#b5cea8",

  -- Terminal ANSI colors (normal)
  terminal_black = "#000000",
  terminal_red = "#f44747",
  terminal_green = "#7ca668",
  terminal_yellow = "#DCDCAA",
  terminal_blue = "#569cd6",
  terminal_magenta = "#C586C0",
  terminal_cyan = "#4EC9B0",
  terminal_white = "#FFFFFF",

  -- Terminal ANSI colors (bright)
  terminal_bright_black = "#808080",
  terminal_bright_red = "#f44747",
  terminal_bright_green = "#b5cea8",
  terminal_bright_yellow = "#DCDCAA",
  terminal_bright_blue = "#9cdcfe",
  terminal_bright_magenta = "#C586C0",
  terminal_bright_cyan = "#4EC9B0",
  terminal_bright_white = "#FFFFFF",

  -- Special
  none = "NONE",
}
