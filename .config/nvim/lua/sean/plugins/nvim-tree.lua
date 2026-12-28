return {
  'nvim-tree/nvim-tree.lua',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  cmd = 'NvimTreeToggle',
  keys = {
    { '<leader>e', '<cmd>NvimTreeToggle<CR>', desc = 'Toggle file tree' },
  },
  opts = {
    -- Keep Oil as the directory editor.
    hijack_netrw = false,
    hijack_directories = { enable = false },
    update_focused_file = { enable = true },
  },
}
