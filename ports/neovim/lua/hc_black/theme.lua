-- ========================================================================
-- hc_black Theme Module
-- Core theme logic - highlight group definitions
-- ========================================================================

local M = {}

-- Helper function to set highlights
local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- ========================================================================
-- Theme Application
-- ========================================================================

-- Apply the theme with given colors and config
-- @param colors table Color palette
-- @param config table Configuration options
function M.apply(colors, config)
  local c = colors
  local cfg = config

  -- Apply transparency if enabled
  local bg = cfg.transparent and c.none or c.bg
  local sidebar_bg = cfg.transparent_sidebar and c.none or c.bg

  -- ========================================================================
  -- Editor UI Highlights
  -- ========================================================================

  hi("Normal", { fg = c.fg, bg = bg })
  hi("NormalFloat", { fg = c.fg, bg = bg })
  hi("FloatBorder", { fg = c.gray, bg = bg })
  hi("Cursor", { fg = c.bg, bg = c.fg })
  hi("lCursor", { fg = c.bg, bg = c.fg })
  hi("CursorLine", { bg = cfg.transparent and c.none or "#0a0a0a" })
  hi("CursorColumn", { bg = cfg.transparent and c.none or "#0a0a0a" })
  hi("ColorColumn", { bg = cfg.transparent and c.none or "#1a1a1a" })

  hi("LineNr", { fg = c.whitespace, bg = bg })
  hi("CursorLineNr", { fg = c.fg, bg = bg, bold = true })
  hi("SignColumn", { fg = c.fg, bg = bg })
  hi("FoldColumn", { fg = c.gray, bg = bg })

  hi("Visual", { bg = c.selection })
  hi("VisualNOS", { bg = c.selection })
  hi("Search", { fg = c.bg, bg = c.yellow })
  hi("IncSearch", { fg = c.bg, bg = c.orange })
  hi("CurSearch", { fg = c.bg, bg = c.orange, bold = true })

  hi("Folded", { fg = c.gray, bg = cfg.transparent and c.none or "#1a1a1a" })

  hi("Pmenu", { fg = c.fg, bg = cfg.transparent and c.none or "#1a1a1a" })
  hi("PmenuSel", { fg = c.bg, bg = c.blue })
  hi("PmenuSbar", { bg = cfg.transparent and c.none or "#2a2a2a" })
  hi("PmenuThumb", { bg = c.gray })

  hi("StatusLine", { fg = c.fg, bg = cfg.transparent and c.none or "#1a1a1a" })
  hi("StatusLineNC", { fg = c.gray, bg = cfg.transparent and c.none or "#0a0a0a" })

  hi("TabLine", { fg = c.gray, bg = cfg.transparent and c.none or "#0a0a0a" })
  hi("TabLineFill", { fg = c.gray, bg = bg })
  hi("TabLineSel", { fg = c.fg, bg = cfg.transparent and c.none or "#1a1a1a", bold = true })

  hi("VertSplit", { fg = c.gray, bg = bg })
  hi("WinSeparator", { fg = c.gray, bg = bg })

  hi("MatchParen", { fg = c.yellow, bg = c.none, bold = true, underline = true })
  hi("Whitespace", { fg = c.whitespace })
  hi("NonText", { fg = c.whitespace })
  hi("SpecialKey", { fg = c.whitespace })
  hi("Conceal", { fg = c.gray })
  hi("Directory", { fg = c.light_blue })
  hi("Title", { fg = c.cyan, bold = true })
  hi("Question", { fg = c.light_blue })
  hi("MoreMsg", { fg = c.light_blue })
  hi("ModeMsg", { fg = c.fg })
  hi("WarningMsg", { fg = c.orange })
  hi("ErrorMsg", { fg = c.red, bold = true })

  hi("SpellBad", { sp = c.red, undercurl = true })
  hi("SpellCap", { sp = c.blue, undercurl = true })
  hi("SpellRare", { sp = c.purple, undercurl = true })
  hi("SpellLocal", { sp = c.cyan, undercurl = true })

  hi("DiffAdd", { fg = c.diff_green, bg = cfg.transparent and c.none or "#1a2a1a" })
  hi("DiffChange", { fg = c.diff_blue, bg = cfg.transparent and c.none or "#1a1a2a" })
  hi("DiffDelete", { fg = c.red, bg = cfg.transparent and c.none or "#2a1a1a" })
  hi("DiffText", { fg = c.fg, bg = cfg.transparent and c.none or "#2a2a4a", bold = true })

  -- ========================================================================
  -- Syntax Highlights
  -- ========================================================================

  local comment_style = vim.tbl_extend("force", { fg = c.comment }, cfg.styles.comments or {})
  hi("Comment", comment_style)
  hi("SpecialComment", comment_style)

  hi("Constant", { fg = c.blue })
  hi("String", vim.tbl_extend("force", { fg = c.orange }, cfg.styles.strings or {}))
  hi("Character", { fg = c.blue })
  hi("Number", { fg = c.light_green })
  hi("Boolean", { fg = c.blue })
  hi("Float", { fg = c.light_green })

  hi("Identifier", vim.tbl_extend("force", { fg = c.light_blue }, cfg.styles.variables or {}))
  hi("Function", vim.tbl_extend("force", { fg = c.yellow }, cfg.styles.functions or {}))

  local keyword_style = vim.tbl_extend("force", { fg = c.blue }, cfg.styles.keywords or {})
  hi("Statement", keyword_style)
  hi("Conditional", vim.tbl_extend("force", { fg = c.purple }, cfg.styles.conditionals or {}))
  hi("Repeat", vim.tbl_extend("force", { fg = c.purple }, cfg.styles.conditionals or {}))
  hi("Label", { fg = c.purple })
  hi("Operator", { fg = c.gray })
  hi("Keyword", keyword_style)
  hi("Exception", { fg = c.purple })

  hi("PreProc", { fg = c.blue })
  hi("Include", { fg = c.purple })
  hi("Define", { fg = c.blue })
  hi("Macro", { fg = c.blue })
  hi("PreCondit", { fg = c.blue })

  hi("Type", { fg = c.cyan })
  hi("StorageClass", { fg = c.blue })
  hi("Structure", { fg = c.cyan })
  hi("Typedef", { fg = c.cyan })

  hi("Special", { fg = c.blue })
  hi("SpecialChar", { fg = c.blue })
  hi("Tag", { fg = c.blue })
  hi("Delimiter", { fg = c.fg })
  hi("Debug", { fg = c.red })

  hi("Underlined", { fg = c.light_blue, underline = true })
  hi("Ignore", { fg = c.gray })
  hi("Error", { fg = c.red, bold = true })
  hi("Todo", { fg = c.yellow, bg = c.none, bold = true })

  -- ========================================================================
  -- Tree-sitter Highlights
  -- ========================================================================

  if cfg.integrations.treesitter then
    hi("@comment", { link = "Comment" })
    hi("@comment.documentation", comment_style)
    hi("@constant", vim.tbl_extend("force", { fg = c.blue }, cfg.styles.constants or {}))
    hi("@constant.builtin", vim.tbl_extend("force", { fg = c.blue }, cfg.styles.constants or {}))
    hi("@string", vim.tbl_extend("force", { fg = c.orange }, cfg.styles.strings or {}))
    hi("@string.regexp", { fg = c.dark_red })
    hi("@string.escape", { fg = c.blue })
    hi("@character", { fg = c.blue })
    hi("@number", { fg = c.light_green })
    hi("@boolean", { fg = c.blue })
    hi("@function", vim.tbl_extend("force", { fg = c.yellow }, cfg.styles.functions or {}))
    hi("@function.builtin", vim.tbl_extend("force", { fg = c.yellow }, cfg.styles.functions or {}))
    hi("@function.call", vim.tbl_extend("force", { fg = c.yellow }, cfg.styles.functions or {}))
    hi("@function.method", vim.tbl_extend("force", { fg = c.yellow }, cfg.styles.functions or {}))
    hi("@constructor", { fg = c.cyan })
    hi("@keyword", keyword_style)
    hi("@keyword.function", keyword_style)
    hi("@keyword.return", vim.tbl_extend("force", { fg = c.purple }, cfg.styles.keywords or {}))
    hi("@keyword.conditional", vim.tbl_extend("force", { fg = c.purple }, cfg.styles.conditionals or {}))
    hi("@operator", { fg = c.gray })
    hi("@variable", vim.tbl_extend("force", { fg = c.light_blue }, cfg.styles.variables or {}))
    hi("@variable.builtin", { fg = c.blue })
    hi("@variable.parameter", vim.tbl_extend("force", { fg = c.light_blue }, cfg.styles.variables or {}))
    hi("@variable.member", vim.tbl_extend("force", { fg = c.light_blue }, cfg.styles.variables or {}))
    hi("@type", { fg = c.cyan })
    hi("@type.builtin", { fg = c.cyan })
    hi("@property", { fg = c.light_blue })
    hi("@punctuation.delimiter", { fg = c.fg })
    hi("@punctuation.bracket", { fg = c.dark_gray })
    hi("@tag", { fg = c.blue })
    hi("@tag.attribute", { fg = c.light_blue })
    hi("@markup.strong", { bold = true })
    hi("@markup.italic", { italic = true })
    hi("@markup.heading", { fg = c.cyan, bold = true })
    hi("@markup.link", { fg = c.light_blue, underline = true })
  end

  -- ========================================================================
  -- LSP Diagnostics
  -- ========================================================================

  if cfg.integrations.lsp then
    hi("DiagnosticError", { fg = c.red })
    hi("DiagnosticWarn", { fg = c.orange })
    hi("DiagnosticInfo", { fg = c.light_blue })
    hi("DiagnosticHint", { fg = c.cyan })

    hi("DiagnosticUnderlineError", { sp = c.red, undercurl = true })
    hi("DiagnosticUnderlineWarn", { sp = c.orange, undercurl = true })
    hi("DiagnosticUnderlineInfo", { sp = c.light_blue, undercurl = true })
    hi("DiagnosticUnderlineHint", { sp = c.cyan, undercurl = true })

    hi("DiagnosticSignError", { fg = c.red, bg = bg })
    hi("DiagnosticSignWarn", { fg = c.orange, bg = bg })
    hi("DiagnosticSignInfo", { fg = c.light_blue, bg = bg })
    hi("DiagnosticSignHint", { fg = c.cyan, bg = bg })
  end

  -- ========================================================================
  -- Git Signs
  -- ========================================================================

  if cfg.integrations.gitsigns then
    hi("GitSignsAdd", { fg = c.light_green, bg = bg })
    hi("GitSignsChange", { fg = c.blue, bg = bg })
    hi("GitSignsDelete", { fg = c.red, bg = bg })
  end

  -- ========================================================================
  -- Plugin Integrations
  -- ========================================================================

  -- Telescope
  if cfg.integrations.telescope then
    hi("TelescopeBorder", { fg = c.gray, bg = bg })
    hi("TelescopeSelection", { fg = c.fg, bg = c.selection, bold = true })
    hi("TelescopeMatching", { fg = c.yellow, bold = true })
  end

  -- NeoTree
  if cfg.integrations.neo_tree then
    hi("NeoTreeDirectoryIcon", { fg = c.light_blue })
    hi("NeoTreeGitAdded", { fg = c.light_green })
    hi("NeoTreeGitModified", { fg = c.blue })
    hi("NeoTreeGitDeleted", { fg = c.red })
    hi("NeoTreeNormal", { fg = c.fg, bg = sidebar_bg })
    hi("NeoTreeNormalNC", { fg = c.fg, bg = sidebar_bg })
  end

  -- WhichKey
  if cfg.integrations.which_key then
    hi("WhichKey", { fg = c.yellow, bold = true })
    hi("WhichKeyGroup", { fg = c.cyan })
  end

  -- Indent Blankline
  if cfg.integrations.indent_blankline then
    hi("IblIndent", { fg = c.indent_guide })
    hi("IndentBlanklineChar", { fg = c.indent_guide })
  end

  -- nvim-cmp
  if cfg.integrations.cmp then
    hi("CmpItemAbbrMatch", { fg = c.yellow, bold = true })
    hi("CmpItemAbbrMatchFuzzy", { fg = c.yellow })
    hi("CmpItemKindVariable", { fg = c.light_blue })
    hi("CmpItemKindFunction", { fg = c.yellow })
    hi("CmpItemKindMethod", { fg = c.yellow })
    hi("CmpItemKindKeyword", { fg = c.blue })
    hi("CmpItemKindClass", { fg = c.cyan })
    hi("CmpItemKindInterface", { fg = c.cyan })
  end

  -- nvim-notify
  if cfg.integrations.notify then
    hi("NotifyERRORBorder", { fg = c.red })
    hi("NotifyWARNBorder", { fg = c.orange })
    hi("NotifyINFOBorder", { fg = c.light_blue })
    hi("NotifyDEBUGBorder", { fg = c.gray })
    hi("NotifyTRACEBorder", { fg = c.purple })
    hi("NotifyERRORTitle", { fg = c.red, bold = true })
    hi("NotifyWARNTitle", { fg = c.orange, bold = true })
    hi("NotifyINFOTitle", { fg = c.light_blue, bold = true })
    hi("NotifyDEBUGTitle", { fg = c.gray, bold = true })
    hi("NotifyTRACETitle", { fg = c.purple, bold = true })
  end

  -- Terminal colors
  if cfg.terminal_colors then
    vim.g.terminal_color_0 = "#000000"
    vim.g.terminal_color_1 = c.red
    vim.g.terminal_color_2 = c.comment
    vim.g.terminal_color_3 = c.yellow
    vim.g.terminal_color_4 = c.blue
    vim.g.terminal_color_5 = c.purple
    vim.g.terminal_color_6 = c.cyan
    vim.g.terminal_color_7 = c.fg
    vim.g.terminal_color_8 = c.gray
    vim.g.terminal_color_9 = c.red
    vim.g.terminal_color_10 = c.light_green
    vim.g.terminal_color_11 = c.yellow
    vim.g.terminal_color_12 = c.light_blue
    vim.g.terminal_color_13 = c.purple
    vim.g.terminal_color_14 = c.cyan
    vim.g.terminal_color_15 = c.fg
  end
end

-- Get colors for statusline plugins (lualine, etc.)
-- @param colors table Color palette
-- @return table Colors formatted for statusline plugins
function M.get_statusline_colors(colors)
  return {
    bg = colors.bg,
    fg = colors.fg,
    black = "#000000",
    white = "#FFFFFF",
    red = colors.red,
    green = colors.light_green,
    blue = colors.blue,
    yellow = colors.yellow,
    cyan = colors.cyan,
    purple = colors.purple,
    orange = colors.orange,
    gray = colors.gray,
  }
end

return M

