return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  dependencies = {
    'williamboman/mason.nvim',
    { 'windwp/nvim-ts-autotag', opts = {} },
  },
  config = function()
    local ts = require 'nvim-treesitter'
    ts.setup { install_dir = vim.fn.stdpath 'data' .. '/site' }

    -- Neovim ships matching parsers and queries for Lua, Vim, Markdown and query files.
    local function install_parsers()
      ts.install {
        'go',
        'cpp',
        'python',
        'java',
        'json',
        'javascript',
        'typescript',
        'tsx',
        'yaml',
        'html',
        'css',
        'svelte',
        'graphql',
        'bash',
        'dockerfile',
        'gitignore',
      }
    end

    if vim.fn.executable 'tree-sitter' == 1 then
      install_parsers()
    else
      require('mason-registry'):on(
        'package:install:success',
        vim.schedule_wrap(function(pkg)
          if pkg.name == 'tree-sitter-cli' then
            install_parsers()
          end
        end)
      )
    end

    vim.api.nvim_create_autocmd('FileType', {
      callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if lang and vim.treesitter.language.add(lang) and vim.treesitter.query.get(lang, 'highlights') then
          vim.treesitter.start(ev.buf, lang)
        end
      end,
    })
  end,
}
