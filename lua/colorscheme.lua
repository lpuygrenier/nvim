-- Catppuccin colorscheme with explicit highlighting for variables,
-- driven by tree-sitter and LSP semantic tokens. This makes variables,
-- members, parameters and constants visually distinct.
require('catppuccin').setup({
  flavour = 'mocha', -- latte / frappe / macchiato / mocha
  term_colors = true,
  integrations = {
    treesitter = true,
    native_lsp = {
      enabled = true,
      underlines = { references = { enable = false } },
    },
  },
  highlight_overrides = {
    all = {
      ['@variable']           = { fg = '#cba1f4' }, -- variables
      ['@variable.member']    = { fg = '#8bd5ca' }, -- object fields / members
      ['@variable.parameter'] = { fg = '#f5a97f' }, -- function parameters
      ['@constant']           = { fg = '#f7768e' },
      ['@constant.builtin']   = { fg = '#f7768e' },
      ['@property']           = { fg = '#8bd5ca' },
    },
  },
})

vim.cmd.colorscheme('catppuccin')

-- Ensure LSP semantic tokens are enabled so that jdtls can color
-- variables/parameters/fields differently (@lsp.type.* groups).
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.server_capabilities.semanticTokensProvider then
      client.server_capabilities.semanticTokensProvider.full = true
    end
  end,
})
