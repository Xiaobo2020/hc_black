-- ========================================================================
-- hc_black Color Palette Loader
-- This module handles loading the central palette with proper fallbacks
-- and provides color utility functions
-- ========================================================================

local M = {}

-- ========================================================================
-- Fallback Palette
-- ========================================================================
-- This palette is used if the central palette file cannot be loaded
local fallback_palette = {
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

  none = "NONE",
}

-- ========================================================================
-- Palette Loading
-- ========================================================================

-- Try to load palette from central location
local function try_load_palette()
  -- Try loading from the central palette location
  local palette_file = vim.fn.expand("~/.config/themes/hc_black/palette/colors.lua")

  if vim.fn.filereadable(palette_file) == 1 then
    local ok, palette = pcall(dofile, palette_file)
    if ok and palette then
      return palette
    end
  end

  -- Return fallback palette if loading failed
  return fallback_palette
end

-- Load and cache the palette
M.palette = try_load_palette()

-- ========================================================================
-- Color Utility Functions
-- ========================================================================

-- Convert hex color to RGB
-- @param hex string Hex color (e.g., "#FFFFFF")
-- @return table RGB values {r, g, b}
function M.hex_to_rgb(hex)
  hex = hex:gsub("#", "")
  return {
    r = tonumber(hex:sub(1, 2), 16),
    g = tonumber(hex:sub(3, 4), 16),
    b = tonumber(hex:sub(5, 6), 16),
  }
end

-- Convert RGB to hex
-- @param rgb table RGB values {r, g, b}
-- @return string Hex color
function M.rgb_to_hex(rgb)
  return string.format("#%02x%02x%02x", rgb.r, rgb.g, rgb.b)
end

-- Darken a color by a percentage
-- @param hex string Hex color
-- @param percent number Percentage to darken (0-100)
-- @return string Darkened hex color
function M.darken(hex, percent)
  local rgb = M.hex_to_rgb(hex)
  local factor = 1 - (percent / 100)

  rgb.r = math.floor(rgb.r * factor)
  rgb.g = math.floor(rgb.g * factor)
  rgb.b = math.floor(rgb.b * factor)

  return M.rgb_to_hex(rgb)
end

-- Lighten a color by a percentage
-- @param hex string Hex color
-- @param percent number Percentage to lighten (0-100)
-- @return string Lightened hex color
function M.lighten(hex, percent)
  local rgb = M.hex_to_rgb(hex)
  local factor = percent / 100

  rgb.r = math.floor(rgb.r + (255 - rgb.r) * factor)
  rgb.g = math.floor(rgb.g + (255 - rgb.g) * factor)
  rgb.b = math.floor(rgb.b + (255 - rgb.b) * factor)

  return M.rgb_to_hex(rgb)
end

-- Blend two colors
-- @param hex1 string First hex color
-- @param hex2 string Second hex color
-- @param factor number Blend factor (0-1, where 0 is hex1 and 1 is hex2)
-- @return string Blended hex color
function M.blend(hex1, hex2, factor)
  local rgb1 = M.hex_to_rgb(hex1)
  local rgb2 = M.hex_to_rgb(hex2)

  local rgb = {
    r = math.floor(rgb1.r + (rgb2.r - rgb1.r) * factor),
    g = math.floor(rgb1.g + (rgb2.g - rgb1.g) * factor),
    b = math.floor(rgb1.b + (rgb2.b - rgb1.b) * factor),
  }

  return M.rgb_to_hex(rgb)
end

-- ========================================================================
-- Color Shortcuts
-- ========================================================================

-- Get colors with optional overrides
-- @param overrides table Optional color overrides
-- @return table Color table with shortcuts
function M.get_colors(overrides)
  overrides = overrides or {}

  local p = M.palette

  -- Create color shortcuts
  local colors = {
    -- Base
    bg = overrides.bg or p.bg,
    fg = overrides.fg or p.fg,

    -- Syntax
    comment = overrides.comment or p.comment,
    blue = overrides.blue or p.blue,
    cyan = overrides.cyan or p.cyan,
    yellow = overrides.yellow or p.yellow,
    purple = overrides.purple or p.purple,
    orange = overrides.orange or p.orange,
    light_blue = overrides.light_blue or p.light_blue,
    light_green = overrides.light_green or p.light_green,
    red = overrides.red or p.red or p.error,
    dark_red = overrides.dark_red or p.dark_red or p.red,
    light_orange = overrides.light_orange or p.light_orange or p.orange,
    magenta = overrides.magenta or p.magenta or p.purple,

    -- UI
    gray = overrides.gray or p.light_gray or p.gray,
    dark_gray = overrides.dark_gray or p.dark_gray,
    whitespace = overrides.whitespace or p.gray,
    selection = overrides.selection or p.selection,
    visual = overrides.visual or p.visual,
    indent_guide = overrides.indent_guide or p.indent_guide,

    -- Diff
    diff_green = overrides.diff_green or p.git_add,
    diff_blue = overrides.diff_blue or p.git_change,
    diff_red = overrides.diff_red or p.git_delete,

    -- Special
    none = overrides.none or p.none,
  }

  return colors
end

-- Reload the palette from disk
function M.reload()
  M.palette = try_load_palette()
end

return M

