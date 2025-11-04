-- ========================================================================
-- hc_black Palette Loader for Neovim
-- This file handles loading the central palette with proper fallbacks
-- ========================================================================

local M = {}

-- Try multiple paths to find the palette
local function try_load_palette()
  -- Path 1: Direct dofile from absolute path
  local palette_file = vim.fn.expand("~/.config/themes/hc_black/palette/colors.lua")
  if vim.fn.filereadable(palette_file) == 1 then
    return dofile(palette_file)
  end

  -- Path 2: Return fallback palette
  return {
    -- Inline fallback palette
    bg = "#000000", fg = "#FFFFFF",
    comment = "#7ca668", blue = "#569cd6", cyan = "#4EC9B0",
    yellow = "#DCDCAA", purple = "#C586C0", orange = "#ce9178",
    light_blue = "#9cdcfe", light_green = "#b5cea8", red = "#f44747",
    dark_red = "#d16969", light_orange = "#d7ba7d", magenta = "#b46695",
    gray = "#7c7c7c", dark_gray = "#808080", light_gray = "#d4d4d4",
    selection = "#264F78", visual = "#008000", indent_guide = "#404040",
    cursor_line = "#0a0a0a", color_column = "#1a1a1a",
    pmenu_bg = "#1a1a1a", statusline_bg = "#1a1a1a",
    git_add = "#b5cea8", git_change = "#569cd6", git_delete = "#f44747",
    error = "#f44747", warn = "#ce9178", info = "#9cdcfe",
    hint = "#4EC9B0", ok = "#b5cea8",
    none = "NONE"
  }
end

M.load = function()
  return try_load_palette()
end

return M
