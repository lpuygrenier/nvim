-- Speed up startup by enabling the Lua loader cache
vim.loader.enable()

-- Leader key: Space (used for <Space>ca code actions, <Space>sg grep, ...)
vim.g.mapleader = ' '

-- Basic options
vim.opt.number = true
vim.opt.relativenumber = false 
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.termguicolors = true
vim.opt.mouse = 'a'

-- Load and configure plugins
vim.pack.add({
  'https://github.com/neovim/nvim-lspconfig',
})
require('plugins')
