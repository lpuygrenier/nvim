vim.pack.add({
  {
    src = 'https://github.com/JavaHello/spring-boot.nvim',
    version = '218c0c26c14d99feca778e4d13f5ec3e8b1b60f0',
  },
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/mfussenegger/nvim-dap',

  'https://github.com/nvim-java/nvim-java',
  'https://github.com/catppuccin/nvim',

  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
})

require('java').setup()

vim.lsp.config('jdtls', {
  settings = {
    java = {
      sources = {
        organizeImports = {
          starThreshold = 99,
          staticStarThreshold = 99,
        },
      },
      saveActions = {
        organizeImports = true,
      },
    },
  },
})
vim.lsp.enable('jdtls')

-- Native LSP autocompletion (built into Neovim 0.11+)
vim.opt.completeopt = { 'menuone', 'noselect', 'popup' }

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not (client and client.server_capabilities.completionProvider) then
      return
    end

    -- Trigger on every identifier character, not just the server's
    -- trigger characters (jdtls alone only triggers on '.').
    local triggers = client.server_capabilities.completionProvider.triggerCharacters or {}
    for i = 97, 122 do
      triggers[#triggers + 1] = string.char(i)
    end
    for i = 65, 90 do
      triggers[#triggers + 1] = string.char(i)
    end
    triggers[#triggers + 1] = '_'

    vim.lsp.completion.enable(true, args.data.client_id, args.buf, {
      autotrigger = true,
    })
  end,
})

vim.keymap.set('i', '<C-Space>', function()
  vim.lsp.completion.get()
end, { desc = 'Trigger LSP completion' })

-- Fuzzy file finder (double-<Space>, IntelliJ double-Shift equivalent)
vim.keymap.set('n', '<Space><Space>', function()
  local builtin = require('telescope.builtin')
  if not pcall(builtin.git_files) then
    builtin.find_files()
  end
end, { desc = 'Find files (fuzzy)' })

-- Search in files (IntelliJ Ctrl+Shift+F): native :grep + quickfix
local function grep_files()
  vim.ui.input({ prompt = 'Search in files: ' }, function(query)
    if not query or query == '' then
      return
    end
    vim.cmd.grep({ args = { query } })
    vim.cmd.copen()
  end)
end
vim.keymap.set('n', '<C-S-F>', grep_files, { desc = 'Find in files (grep)' })
vim.keymap.set('n', '<Space>sg', grep_files, { desc = 'Find in files (grep)' })
vim.keymap.set('n', ']q', vim.cmd.cnext, { desc = 'Next grep match' })
vim.keymap.set('n', '[q', vim.cmd.cprev, { desc = 'Previous grep match' })

-- Context actions (IntelliJ Alt+Enter)
vim.keymap.set('n', '<Leader>ca', vim.lsp.buf.code_action, { desc = 'LSP code action' })
vim.keymap.set('v', '<Leader>ca', vim.lsp.buf.code_action, { desc = 'LSP code action (visual)' })
vim.keymap.set('n', '<M-CR>', vim.lsp.buf.code_action, { desc = 'LSP code action (Alt+Enter)' })
vim.keymap.set('v', '<M-CR>', vim.lsp.buf.code_action, { desc = 'LSP code action (Alt+Enter, visual)' })

require('colorscheme')
require('terminal-cmd')
require('mappings')
