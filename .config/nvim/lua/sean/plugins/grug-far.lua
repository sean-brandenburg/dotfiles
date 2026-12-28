return {
  'MagicDuck/grug-far.nvim',
  keys = {
    {
      '<leader>R',
      function()
        local root = vim.fs.root(0, '.git') or vim.fs.root(0, 'go.mod') or vim.fn.getcwd()
        require('grug-far').open {
          prefills = { search = vim.fn.expand '<cword>', paths = vim.fn.fnameescape(root), flags = '-F -w' },
        }
      end,
      desc = 'Replace word across project',
    },
  },
}
