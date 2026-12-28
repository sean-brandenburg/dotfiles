return {
  'echasnovski/mini.nvim',
  config = function()
    require('mini.icons').setup()
    require('mini.ai').setup {
      n_lines = 500,
      mappings = {
        around_next = '',
        inside_next = '',
        around_last = '',
        inside_last = '',
        goto_left = '',
        goto_right = '',
      },
    }
  end,
}
