vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.opt.number = true
vim.opt.signcolumn = 'number'
vim.opt.clipboard = "unnamedplus"

vim.opt.tabstop = 4      -- tab width
vim.opt.shiftwidth = 4   -- indent width (< and >)
vim.opt.expandtab = true -- use spaces instead of tabs

vim.filetype.add({
    extension = { mojo = "mojo" },
})

require('config.lazy')
