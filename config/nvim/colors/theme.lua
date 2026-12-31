-- Reset existing highlights

-- this is a basic color config copied from other config

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "theme"
vim.o.termguicolors = true

-- 1. Color palette
local c = {
  bg      = "#", -- main background
  bg_alt  = "#", -- statusline, floats, cursorline
  fg      = "#", -- main text
  fg_dim  = "#", -- comments, line numbers
  border  = "#", -- muted gold border/accent
  blue    = "#", -- functions, keywords
  cyan    = "#", -- types, properties
  green   = "#", -- strings
  yellow  = "#", -- constants, warnings
  red     = "#", -- errors, builtins
  purple  = "#", -- statements, specials
  sel     = "#", -- visual selection
}

local hl = vim.api.nvim_set_hl

-- 2. Editor UI
hl(0, "Normal",       { fg = c.fg, bg = c.bg })
hl(0, "NormalFloat",  { fg = c.fg, bg = c.bg_alt })
hl(0, "FloatBorder",  { fg = c.border, bg = c.bg_alt })
hl(0, "CursorLine",   { bg = c.bg_alt })
hl(0, "CursorLineNr", { fg = c.border, bold = true })
hl(0, "LineNr",       { fg = c.fg_dim })
hl(0, "SignColumn",   { bg = c.bg })
hl(0, "Visual",       { bg = c.sel })
hl(0, "Search",       { fg = c.bg, bg = c.yellow })
hl(0, "IncSearch",    { fg = c.bg, bg = c.blue })
hl(0, "VertSplit",    { fg = c.bg_alt })
hl(0, "WinSeparator", { fg = c.bg_alt })
hl(0, "StatusLine",   { fg = c.fg, bg = c.bg_alt })
hl(0, "Pmenu",        { fg = c.fg, bg = c.bg_alt })
hl(0, "PmenuSel",     { fg = c.bg, bg = c.blue, bold = true })

-- 3. Classic Syntax
hl(0, "Comment",      { fg = c.fg_dim, italic = true })
hl(0, "String",       { fg = c.green })
hl(0, "Number",       { fg = c.yellow })
hl(0, "Boolean",      { fg = c.yellow })
hl(0, "Constant",     { fg = c.yellow })
hl(0, "Identifier",   { fg = c.fg })
hl(0, "Function",     { fg = c.blue })
hl(0, "Keyword",      { fg = c.purple, italic = true })
hl(0, "Statement",    { fg = c.purple })
hl(0, "Type",         { fg = c.cyan })
hl(0, "Operator",     { fg = c.fg })
hl(0, "PreProc",      { fg = c.border })
hl(0, "Special",      { fg = c.cyan })
hl(0, "Error",        { fg = c.red, bold = true })

-- 4. Treesitter highlights (links back to syntax groups)
hl(0, "@comment",         { link = "Comment" })
hl(0, "@string",          { link = "String" })
hl(0, "@number",          { link = "Number" })
hl(0, "@function",        { link = "Function" })
hl(0, "@function.call",   { link = "Function" })
hl(0, "@keyword",         { link = "Keyword" })
hl(0, "@type",            { link = "Type" })
hl(0, "@property",        { fg = c.cyan })
hl(0, "@variable",        { fg = c.fg })
hl(0, "@variable.builtin",{ fg = c.red })

-- 5. Diagnostics (LSP)
hl(0, "DiagnosticError", { fg = c.red })
hl(0, "DiagnosticWarn",  { fg = c.yellow })
hl(0, "DiagnosticInfo",  { fg = c.blue })
hl(0, "DiagnosticHint",  { fg = c.cyan })
