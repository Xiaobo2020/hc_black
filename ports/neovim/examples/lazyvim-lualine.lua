-- ========================================================================
-- Example LazyVim Lualine Configuration with hc_black theme
-- Save this file as: ~/.config/nvim/lua/plugins/lualine.lua
-- ========================================================================

return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  opts = function()
    return {
      options = {
        -- Use hc_black theme for lualine
        theme = require("hc_black").lualine(),

        -- Optional: Powerline separators (recommended for hc_black)
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },

        -- Other options
        globalstatus = true,
        disabled_filetypes = { statusline = { "dashboard", "alpha" } },
      },

      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch" },
        lualine_c = {
          {
            "diagnostics",
            symbols = {
              error = " ",
              warn = " ",
              info = " ",
              hint = " ",
            },
          },
          { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
          { "filename", path = 1 },
        },
        lualine_x = {
          {
            "diff",
            symbols = {
              added = " ",
              modified = " ",
              removed = " ",
            },
          },
        },
        lualine_y = {
          { "progress", separator = " ", padding = { left = 1, right = 0 } },
          { "location", padding = { left = 0, right = 1 } },
        },
        lualine_z = {
          function()
            return " " .. os.date("%R")
          end,
        },
      },

      extensions = { "neo-tree", "lazy" },
    }
  end,
}

