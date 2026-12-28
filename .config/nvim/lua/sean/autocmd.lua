vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('sean-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('GoShortcuts', { clear = true }),
  pattern = 'go',
  callback = function(ev)
    local go = require 'sean.go'
    vim.keymap.set('n', '<leader>ta', go.alternate, { buffer = ev.buf, desc = 'Switch Go source/test' })
  end,
})
