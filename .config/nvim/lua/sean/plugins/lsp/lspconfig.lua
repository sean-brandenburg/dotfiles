return {
  'neovim/nvim-lspconfig',
  -- Register overrides before Mason enables installed servers.
  priority = 60,
  dependencies = {
    'hrsh7th/cmp-nvim-lsp',
  },
  config = function()
    local cmp_nvim_lsp = require 'cmp_nvim_lsp'

    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('UserLspConfig', {}),
      callback = function(ev)
        local function map(key, action, desc)
          vim.keymap.set('n', key, action, { buffer = ev.buf, silent = true, desc = desc })
        end

        map('gr', '<cmd>Telescope lsp_references<CR>', 'Find references')
        map('gd', '<cmd>Telescope lsp_definitions<CR>', 'Find definitions')
        map('gi', '<cmd>Telescope lsp_implementations<CR>', 'Find implementations')
        map('<leader>r', vim.lsp.buf.rename, 'Rename symbol')
        map('K', vim.lsp.buf.hover, 'Show documentation')
      end,
    })

    vim.diagnostic.config {
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = '',
          [vim.diagnostic.severity.WARN] = '',
          [vim.diagnostic.severity.HINT] = '󰠠',
          [vim.diagnostic.severity.INFO] = '',
        },
      },
    }

    vim.lsp.config('*', { capabilities = cmp_nvim_lsp.default_capabilities() })
    vim.lsp.config('lua_ls', {
      settings = {
        Lua = {
          diagnostics = { globals = { 'vim' } },
          completion = { callSnippet = 'Replace' },
        },
      },
    })
    vim.lsp.config('gopls', {
      settings = {
        gopls = {
          completeUnimported = true,
          analyses = { unusedparams = true },
        },
      },
    })
    vim.lsp.config('ruby_lsp', {
      init_options = { formatter = 'rubocop' },
    })
  end,
}
