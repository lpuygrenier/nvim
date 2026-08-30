-- native 
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

vim.keymap.set('n', '<Tab>', vim.cmd.bnext, { desc = 'Go to next buffer' })
vim.keymap.set('n', '<S-Tab>', vim.cmd.bprevious, { desc = 'Go to previous buffer' })


-- lsp related
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Open diagnostic float" })
vim.keymap.set("n", "<leader>e", ":Explore<CR>", { desc = "Open explorer" })
vim.keymap.set("n", "<leader>gf", ":Telescope live_grep<CR>", { desc = "Grep in files" })

-- terminal float commands
vim.keymap.set("n", "<leader>tg", ":FloatTerm lazygit 0<CR>i", { desc = "Open lazygit", silent = true })
vim.keymap.set("n", "<leader>to", ":FloatTerm opencode 1<CR>i", { desc = "Open opencode", silent = true })
vim.keymap.set("n", "<leader>tt", ":FloatTerm zsh 2<CR>i", { desc = "Open a floating terminal", silent = true })

