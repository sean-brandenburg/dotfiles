return {
  'williamboman/mason.nvim',
  dependencies = {
    'williamboman/mason-lspconfig.nvim',
    'WhoIsSethDaniel/mason-tool-installer.nvim',
  },
  config = function()
    local mason = require 'mason'
    local mason_lspconfig = require 'mason-lspconfig'
    local mason_tool_installer = require 'mason-tool-installer'

    mason.setup {
      ui = {
        icons = {
          package_installed = '✓',
          package_pending = '➜',
          package_uninstalled = '✗',
        },
      },
    }

    mason_lspconfig.setup {
      ensure_installed = {
        'gopls',
        'jdtls',
        'ts_ls',
        'html',
        'cssls',
        'tailwindcss',
        'svelte',
        'lua_ls',
        'pyright',
        'ruby_lsp',
      },
    }

    mason_tool_installer.setup {
      ensure_installed = {
        'tree-sitter-cli',
        'prettier',
        'stylua',
        'nixpkgs-fmt',

        -- Linters
        'golangci-lint',
        'staticcheck',
        'revive',
        'pylint',
        'eslint_d',
        'rubocop',
      },
    }
  end,
}
