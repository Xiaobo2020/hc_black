-- ========================================================================
-- hc_black - High Contrast Black Neovim Colorscheme
-- Version: 2.0.0 (LazyVim Compatible)
-- Repository: https://github.com/yourusername/hc_black
-- ========================================================================

local M = {}

-- ========================================================================
-- Module Dependencies
-- ========================================================================

local colors_module = require("hc_black.colors")
local config_module = require("hc_black.config")
local theme_module = require("hc_black.theme")

-- ========================================================================
-- Setup Function
-- ========================================================================

-- Setup the colorscheme with user configuration
-- @param opts table User configuration options
function M.setup(opts)
  -- Merge user config with defaults
  config_module.setup(opts or {})

  -- Store configuration for later use
  M.config = config_module.get()
end

-- ========================================================================
-- Load Function
-- ========================================================================

-- Load and apply the colorscheme
function M.load()
  -- Get current configuration (use defaults if setup wasn't called)
  local cfg = M.config or config_module.defaults

  -- Reset highlighting
  if vim.g.colors_name then
    vim.cmd("highlight clear")
  end

  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  -- Set colorscheme name
  vim.g.colors_name = "hc_black"

  -- Enable true color support
  vim.o.termguicolors = true

  -- Load color palette
  local palette = colors_module.get_colors(cfg.colors)

  -- Apply theme
  theme_module.apply(palette, cfg)

  -- Apply user overrides
  if cfg.overrides then
    local overrides = cfg.overrides(palette)
    for group, opts in pairs(overrides) do
      vim.api.nvim_set_hl(0, group, opts)
    end
  end

  -- Apply custom highlights
  if cfg.custom then
    local custom = cfg.custom(palette)
    for group, opts in pairs(custom) do
      vim.api.nvim_set_hl(0, group, opts)
    end
  end
end

-- ========================================================================
-- Utility Functions
-- ========================================================================

-- Get the color palette
-- @return table Color palette
function M.colors()
  local cfg = M.config or config_module.defaults
  return colors_module.get_colors(cfg.colors)
end

-- Get colors formatted for statusline plugins
-- @return table Statusline colors
function M.statusline_colors()
  local palette = M.colors()
  return theme_module.get_statusline_colors(palette)
end

-- Reload the colorscheme
function M.reload()
  -- Reload palette from disk
  colors_module.reload()

  -- Reapply theme
  M.load()
end

-- Get current configuration
-- @return table Current configuration
function M.get_config()
  return M.config or config_module.defaults
end

-- ========================================================================
-- LazyVim Integration Helpers
-- ========================================================================

-- Get lualine theme
-- @return table Lualine theme configuration
function M.lualine()
  local colors = M.statusline_colors()

  local theme = {
    normal = {
      a = { fg = colors.black, bg = colors.blue, gui = "bold" },
      b = { fg = colors.fg, bg = "#1a1a1a" },
      c = { fg = colors.gray, bg = colors.bg },
    },
    insert = {
      a = { fg = colors.black, bg = colors.green, gui = "bold" },
      b = { fg = colors.fg, bg = "#1a1a1a" },
    },
    visual = {
      a = { fg = colors.black, bg = colors.purple, gui = "bold" },
      b = { fg = colors.fg, bg = "#1a1a1a" },
    },
    replace = {
      a = { fg = colors.black, bg = colors.red, gui = "bold" },
      b = { fg = colors.fg, bg = "#1a1a1a" },
    },
    command = {
      a = { fg = colors.black, bg = colors.yellow, gui = "bold" },
      b = { fg = colors.fg, bg = "#1a1a1a" },
    },
    inactive = {
      a = { fg = colors.gray, bg = "#0a0a0a" },
      b = { fg = colors.gray, bg = "#0a0a0a" },
      c = { fg = colors.gray, bg = colors.bg },
    },
  }

  -- Apply transparency if configured
  if M.config and M.config.transparent then
    theme.normal.c.bg = "NONE"
    theme.inactive.c.bg = "NONE"
  end

  return theme
end

-- Get bufferline colors
-- @return table Bufferline color configuration
function M.bufferline()
  local colors = M.colors()

  return {
    fill = { bg = colors.bg },
    background = { fg = colors.gray, bg = "#0a0a0a" },
    tab = { fg = colors.gray, bg = "#0a0a0a" },
    tab_selected = { fg = colors.fg, bg = "#1a1a1a", bold = true },
    tab_close = { fg = colors.red, bg = "#0a0a0a" },
    close_button = { fg = colors.gray, bg = "#0a0a0a" },
    close_button_visible = { fg = colors.gray, bg = "#0a0a0a" },
    close_button_selected = { fg = colors.red, bg = "#1a1a1a" },
    buffer_visible = { fg = colors.gray, bg = "#0a0a0a" },
    buffer_selected = { fg = colors.fg, bg = "#1a1a1a", bold = true },
    modified = { fg = colors.orange, bg = "#0a0a0a" },
    modified_visible = { fg = colors.orange, bg = "#0a0a0a" },
    modified_selected = { fg = colors.orange, bg = "#1a1a1a" },
    separator = { fg = colors.bg, bg = "#0a0a0a" },
    separator_visible = { fg = colors.bg, bg = "#0a0a0a" },
    separator_selected = { fg = colors.bg, bg = "#0a0a0a" },
    indicator_selected = { fg = colors.blue, bg = "#1a1a1a" },
  }
end

-- ========================================================================
-- Backward Compatibility
-- ========================================================================

-- For users calling require("hc_black").load() directly
-- This ensures backward compatibility with old configs
if not M.config then
  M.config = config_module.defaults
end

return M

