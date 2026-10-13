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

require('config.pack')

require('plugins.catpuccin')
require('plugins.kanagawa')
require('plugins.blink')
require('plugins.lspconfig')
require('plugins.treesitter')
require('plugins.lualine')
require('plugins.neotree')
require('plugins.grug_far')
require('plugins.markdown-preview')
require('plugins.lean')
require('plugins.neogit')
