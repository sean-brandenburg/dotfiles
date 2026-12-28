return {
  'nvim-neotest/neotest',
  dependencies = {
    'nvim-neotest/nvim-nio',
    'nvim-lua/plenary.nvim',
    'antoinemadec/FixCursorHold.nvim',
    'nvim-treesitter/nvim-treesitter',
    { 'fredrikaverpil/neotest-golang', version = '*' },
  },
  opts = function()
    return {
      adapters = {
        require 'neotest-golang' {
          go_test_args = { '-v' },
          testify_enabled = true,
          runner = 'gotestsum',
        },
      },
      output = { open_on_run = true },
      discovery = { enabled = true, concurrent = 0 },
      running = { concurrent = true },
      summary = { animated = true },
    }
  end,
  keys = {
    {
      '<leader>tl',
      function()
        require('neotest').run.run_last()
      end,
      desc = '[T]est [L]ast',
    },
    {
      '<leader>tr',
      function()
        require('neotest').run.run()
      end,
      desc = '[T]est [R]un Nearest',
    },
    {
      '<leader>tR',
      function()
        require('neotest').run.run { extra_args = { go_test_args = { '-v', '-race', '-count=1' } } }
      end,
      desc = 'Run nearest Go test with race detection',
    },
    {
      '<leader>td',
      function()
        require('neotest').run.run { suite = false, strategy = 'dap' }
      end,
      desc = '[T]est [D]ebug',
    },
    {
      '<leader>tf',
      function()
        require('neotest').run.run(vim.fn.expand '%')
      end,
      desc = '[T]est [F]ile',
    },
    {
      '<leader>ts',
      function()
        require('neotest').summary.toggle()
      end,
      desc = '[T]est [S]ummary',
    },
  },
}
