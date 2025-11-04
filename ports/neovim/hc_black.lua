-- ========================================================================
-- hc_black.lua - High Contrast Black Neovim Colorscheme
-- Version: 1.0.0
-- Repository: https://github.com/yourusername/hc_black
-- ========================================================================

-- Reset highlighting
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "hc_black"
vim.o.termguicolors = true

-- ========================================================================
-- Load Palette from Central Source
-- ========================================================================

-- Load palette using dofile for simplicity
local palette_file = vim.fn.expand("~/.config/themes/hc_black/palette/colors.lua")
local palette = {}

if vim.fn.filereadable(palette_file) == 1 then
  palette = dofile(palette_file)
else
  vim.notify("hc_black: Could not load central palette, using inline colors", vim.log.levels.WARN)
  -- Inline fallback
  palette = {
    bg = "#000000", fg = "#FFFFFF", comment = "#7ca668",
    blue = "#569cd6", cyan = "#4EC9B0", yellow = "#DCDCAA",
    purple = "#C586C0", orange = "#ce9178", light_blue = "#9cdcfe",
    light_green = "#b5cea8", red = "#f44747", dark_red = "#d16969",
    light_orange = "#d7ba7d", magenta = "#b46695",
    gray = "#7c7c7c", dark_gray = "#808080", light_gray = "#d4d4d4",
    selection = "#264F78", visual = "#008000", indent_guide = "#404040",
    git_add = "#b5cea8", git_change = "#569cd6", git_delete = "#f44747",
    none = "NONE"
  }
end

-- Color shortcuts
local c = {
  bg = palette.bg,
  fg = palette.fg,
  selection = palette.selection,
  visual = palette.visual,
  whitespace = palette.gray,
  indent_guide = palette.indent_guide,
  comment = palette.comment,
  blue = palette.blue,
  cyan = palette.cyan,
  orange = palette.orange,
  light_orange = palette.light_orange or palette.orange,
  light_green = palette.light_green,
  yellow = palette.yellow,
  purple = palette.purple,
  magenta = palette.magenta or palette.purple,
  light_blue = palette.light_blue,
  gray = palette.light_gray or palette.gray,
  dark_gray = palette.dark_gray,
  red = palette.red or palette.error,
  dark_red = palette.dark_red or palette.red,
  diff_green = palette.git_add,
  diff_blue = palette.git_change,
  none = palette.none,
}

-- ========================================================================
-- Helper function
-- ========================================================================

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- ========================================================================
-- Editor UI Highlights
-- ========================================================================

hi("Normal", { fg = c.fg, bg = c.bg })
hi("NormalFloat", { fg = c.fg, bg = c.bg })
hi("FloatBorder", { fg = c.gray, bg = c.bg })
hi("Cursor", { fg = c.bg, bg = c.fg })
hi("lCursor", { fg = c.bg, bg = c.fg })
hi("CursorLine", { bg = "#0a0a0a" })
hi("CursorColumn", { bg = "#0a0a0a" })
hi("ColorColumn", { bg = "#1a1a1a" })

hi("LineNr", { fg = c.whitespace, bg = c.bg })
hi("CursorLineNr", { fg = c.fg, bg = c.bg, bold = true })
hi("SignColumn", { fg = c.fg, bg = c.bg })
hi("FoldColumn", { fg = c.gray, bg = c.bg })

hi("Visual", { bg = c.selection })
hi("VisualNOS", { bg = c.selection })
hi("Search", { fg = c.bg, bg = c.yellow })
hi("IncSearch", { fg = c.bg, bg = c.orange })
hi("CurSearch", { fg = c.bg, bg = c.orange, bold = true })

hi("Folded", { fg = c.gray, bg = "#1a1a1a" })

hi("Pmenu", { fg = c.fg, bg = "#1a1a1a" })
hi("PmenuSel", { fg = c.bg, bg = c.blue })
hi("PmenuSbar", { bg = "#2a2a2a" })
hi("PmenuThumb", { bg = c.gray })

hi("StatusLine", { fg = c.fg, bg = "#1a1a1a" })
hi("StatusLineNC", { fg = c.gray, bg = "#0a0a0a" })

hi("TabLine", { fg = c.gray, bg = "#0a0a0a" })
hi("TabLineFill", { fg = c.gray, bg = c.bg })
hi("TabLineSel", { fg = c.fg, bg = "#1a1a1a", bold = true })

hi("VertSplit", { fg = c.gray, bg = c.bg })
hi("WinSeparator", { fg = c.gray, bg = c.bg })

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

hi("DiffAdd", { fg = c.diff_green, bg = "#1a2a1a" })
hi("DiffChange", { fg = c.diff_blue, bg = "#1a1a2a" })
hi("DiffDelete", { fg = c.red, bg = "#2a1a1a" })
hi("DiffText", { fg = c.fg, bg = "#2a2a4a", bold = true })

-- ========================================================================
-- Syntax Highlights
-- ========================================================================

hi("Comment", { fg = c.comment, italic = true })
hi("SpecialComment", { fg = c.comment, italic = true })

hi("Constant", { fg = c.blue })
hi("String", { fg = c.orange })
hi("Character", { fg = c.blue })
hi("Number", { fg = c.light_green })
hi("Boolean", { fg = c.blue })
hi("Float", { fg = c.light_green })

hi("Identifier", { fg = c.light_blue })
hi("Function", { fg = c.yellow })

hi("Statement", { fg = c.blue })
hi("Conditional", { fg = c.purple })
hi("Repeat", { fg = c.purple })
hi("Label", { fg = c.purple })
hi("Operator", { fg = c.gray })
hi("Keyword", { fg = c.blue })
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

hi("@comment", { link = "Comment" })
hi("@comment.documentation", { fg = c.comment, italic = true })
hi("@constant", { fg = c.blue })
hi("@constant.builtin", { fg = c.blue })
hi("@string", { fg = c.orange })
hi("@string.regexp", { fg = c.dark_red })
hi("@string.escape", { fg = c.blue })
hi("@character", { fg = c.blue })
hi("@number", { fg = c.light_green })
hi("@boolean", { fg = c.blue })
hi("@function", { fg = c.yellow })
hi("@function.builtin", { fg = c.yellow })
hi("@function.call", { fg = c.yellow })
hi("@function.method", { fg = c.yellow })
hi("@constructor", { fg = c.cyan })
hi("@keyword", { fg = c.blue })
hi("@keyword.function", { fg = c.blue })
hi("@keyword.return", { fg = c.purple })
hi("@keyword.conditional", { fg = c.purple })
hi("@operator", { fg = c.gray })
hi("@variable", { fg = c.light_blue })
hi("@variable.builtin", { fg = c.blue })
hi("@variable.parameter", { fg = c.light_blue })
hi("@variable.member", { fg = c.light_blue })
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

-- ========================================================================
-- LSP Diagnostics
-- ========================================================================

hi("DiagnosticError", { fg = c.red })
hi("DiagnosticWarn", { fg = c.orange })
hi("DiagnosticInfo", { fg = c.light_blue })
hi("DiagnosticHint", { fg = c.cyan })

hi("DiagnosticUnderlineError", { sp = c.red, undercurl = true })
hi("DiagnosticUnderlineWarn", { sp = c.orange, undercurl = true })
hi("DiagnosticUnderlineInfo", { sp = c.light_blue, undercurl = true })
hi("DiagnosticUnderlineHint", { sp = c.cyan, undercurl = true })

hi("DiagnosticSignError", { fg = c.red, bg = c.bg })
hi("DiagnosticSignWarn", { fg = c.orange, bg = c.bg })
hi("DiagnosticSignInfo", { fg = c.light_blue, bg = c.bg })
hi("DiagnosticSignHint", { fg = c.cyan, bg = c.bg })

-- ========================================================================
-- Git Signs
-- ========================================================================

hi("GitSignsAdd", { fg = c.light_green, bg = c.bg })
hi("GitSignsChange", { fg = c.blue, bg = c.bg })
hi("GitSignsDelete", { fg = c.red, bg = c.bg })

-- ========================================================================
-- Plugins
-- ========================================================================

-- Telescope
hi("TelescopeBorder", { fg = c.gray, bg = c.bg })
hi("TelescopeSelection", { fg = c.fg, bg = c.selection, bold = true })
hi("TelescopeMatching", { fg = c.yellow, bold = true })

-- NeoTree
hi("NeoTreeDirectoryIcon", { fg = c.light_blue })
hi("NeoTreeGitAdded", { fg = c.light_green })
hi("NeoTreeGitModified", { fg = c.blue })
hi("NeoTreeGitDeleted", { fg = c.red })

-- WhichKey
hi("WhichKey", { fg = c.yellow, bold = true })
hi("WhichKeyGroup", { fg = c.cyan })

-- Indent Blankline
hi("IblIndent", { fg = c.indent_guide })

-- Terminal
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
