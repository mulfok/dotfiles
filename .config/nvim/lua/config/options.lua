vim.opt.conceallevel = 0
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4

vim.opt.swapfile = false
vim.opt.clipboard = "unnamedplus"

vim.opt.termguicolors = true

vim.opt.mouse = ""

vim.opt.foldmethod = "indent"
vim.opt.foldlevelstart = 99
vim.g.markdown_folding = 1

-- line numbers
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.foldcolumn = "1"
vim.opt.statuscolumn = "%!v:lua.require'config.statuscolumn'.get()"

