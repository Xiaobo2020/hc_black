-- ========================================================================
-- hc_black Configuration Module
-- Handles user configuration and default options
-- ========================================================================

local M = {}

-- ========================================================================
-- Default Configuration
-- ========================================================================

M.defaults = {
  -- Transparency options
  transparent = false,          -- Transparent background
  transparent_sidebar = false,  -- Transparent sidebars (NeoTree, etc.)

  -- Style options
  styles = {
    comments = { italic = true },
    keywords = { bold = false },
    functions = { bold = false },
    variables = {},
    conditionals = {},
    constants = {},
    strings = {},
  },

  -- Terminal colors
  terminal_colors = true,

  -- Plugin integrations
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

  -- Color overrides
  -- Users can override specific colors
  colors = {},

  -- Highlight overrides
  -- Users can override specific highlight groups
  overrides = function(colors)
    return {}
  end,

  -- Custom highlights
  -- Additional custom highlight groups
  custom = function(colors)
    return {}
  end,
}

-- ========================================================================
-- Configuration Management
-- ========================================================================

-- Current active configuration
M.options = {}

-- Merge user config with defaults
-- @param user_config table User configuration
-- @return table Merged configuration
function M.setup(user_config)
  user_config = user_config or {}

  -- Deep merge function
  local function deep_merge(base, override)
    local result = vim.deepcopy(base)

    for k, v in pairs(override) do
      if type(v) == "table" and type(result[k]) == "table" and not vim.tbl_islist(v) then
        result[k] = deep_merge(result[k], v)
      else
        result[k] = v
      end
    end

    return result
  end

  -- Merge configurations
  M.options = deep_merge(M.defaults, user_config)

  -- Validate configuration
  M.validate()

  return M.options
end

-- Validate configuration
function M.validate()
  -- Validate boolean options
  local bool_opts = { "transparent", "transparent_sidebar", "terminal_colors" }
  for _, opt in ipairs(bool_opts) do
    if M.options[opt] ~= nil and type(M.options[opt]) ~= "boolean" then
      vim.notify(
        string.format("hc_black: Invalid value for '%s'. Expected boolean, got %s", opt, type(M.options[opt])),
        vim.log.levels.WARN
      )
      M.options[opt] = M.defaults[opt]
    end
  end

  -- Validate styles
  if type(M.options.styles) ~= "table" then
    vim.notify("hc_black: 'styles' must be a table", vim.log.levels.WARN)
    M.options.styles = M.defaults.styles
  end

  -- Validate integrations
  if type(M.options.integrations) ~= "table" then
    vim.notify("hc_black: 'integrations' must be a table", vim.log.levels.WARN)
    M.options.integrations = M.defaults.integrations
  end

  -- Validate overrides and custom functions
  if M.options.overrides and type(M.options.overrides) ~= "function" then
    vim.notify("hc_black: 'overrides' must be a function", vim.log.levels.WARN)
    M.options.overrides = M.defaults.overrides
  end

  if M.options.custom and type(M.options.custom) ~= "function" then
    vim.notify("hc_black: 'custom' must be a function", vim.log.levels.WARN)
    M.options.custom = M.defaults.custom
  end
end

-- Get current configuration
function M.get()
  return M.options
end

-- Reset configuration to defaults
function M.reset()
  M.options = vim.deepcopy(M.defaults)
  return M.options
end

-- Update specific configuration option
-- @param key string Configuration key
-- @param value any New value
function M.set(key, value)
  M.options[key] = value
  M.validate()
end

-- Check if integration is enabled
-- @param name string Integration name
-- @return boolean
function M.is_integration_enabled(name)
  return M.options.integrations[name] == true
end

-- Get style for a specific element
-- @param element string Element name (comments, keywords, etc.)
-- @return table Style options
function M.get_style(element)
  return M.options.styles[element] or {}
end

return M

