-- ========================================================================
-- Example LazyVim Colorscheme Configuration for hc_black
-- Save this file as: ~/.config/nvim/lua/plugins/colorscheme.lua
-- ========================================================================

return {
  -- Configure hc_black theme
  {
    "hc_black",
    dir = "~/.config/themes/hc_black/ports/neovim",
    lazy = false,
    priority = 1000,

    -- Configuration options
    opts = {
      -- Transparency settings
      transparent = false,
      transparent_sidebar = false,

      -- Style customization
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

      -- Plugin integrations (all enabled by default)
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

      -- Custom color overrides (optional)
      colors = {
        -- Uncomment to override specific colors
        -- bg = "#000000",
        -- fg = "#FFFFFF",
        -- blue = "#569cd6",
      },

      -- Custom highlight group overrides (optional)
      overrides = function(colors)
        return {
          -- Example: Make comments cyan instead of green
          -- Comment = { fg = colors.cyan, italic = true },

          -- Example: Bold function names
          -- ["@function"] = { fg = colors.yellow, bold = true },
        }
      end,

      -- Additional custom highlights (optional)
      custom = function(colors)
        return {
          -- Add your custom highlight groups here
        }
      end,
    },

    -- Setup function
    config = function(_, opts)
      require("hc_black").setup(opts)
      vim.cmd("colorscheme hc_black")
    end,
  },

  -- Set hc_black as the default LazyVim colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "hc_black",
    },
  },
}

