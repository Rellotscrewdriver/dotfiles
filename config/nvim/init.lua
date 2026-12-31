local opt = vim.opt

-- this is a basic config and colorscheme

-- vim.cmd.colorscheme("theme")

-- Line numbers
opt.number = true

-- Tabs & indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

-- Appearance
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8

opt.clipboard = "unnamedplus" -- sync with system clipboard

vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.highlight.hl_op({ timeout = 300 })
  end,
})
