-- ========================================================================
-- hc_black Plugin Initialization
-- This file is automatically loaded by Neovim's plugin system
-- ========================================================================

-- Only load once
if vim.g.loaded_hc_black then
  return
end
vim.g.loaded_hc_black = true

-- Create user commands
vim.api.nvim_create_user_command("HcBlackReload", function()
  require("hc_black").reload()
  vim.notify("hc_black: Theme reloaded", vim.log.levels.INFO)
end, {
  desc = "Reload hc_black colorscheme from disk",
})

vim.api.nvim_create_user_command("HcBlackColors", function()
  local colors = require("hc_black").colors()
  print(vim.inspect(colors))
end, {
  desc = "Display hc_black color palette",
})

vim.api.nvim_create_user_command("HcBlackConfig", function()
  local config = require("hc_black").get_config()
  print(vim.inspect(config))
end, {
  desc = "Display hc_black configuration",
})

