local keymap = vim.keymap
-- unbind Q
keymap.set('n', 'Q', '<nop>')
keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

keymap.set('i', 'jk', '<ESC>', { desc = 'Exit insert mode with jk' })

-- Use the same prompt as LSP rename, but replace literal words in this file only.
keymap.set('n', '<leader>sr', function()
  local buf = vim.api.nvim_get_current_buf()
  local word = vim.fn.expand '<cword>'
  if word == '' or not vim.bo.modifiable then
    return
  end

  vim.ui.input({ prompt = 'Replace in file: ', default = word, scope = 'cursor' }, function(input)
    if not input or input == '' or input == word or vim.api.nvim_get_current_buf() ~= buf then
      return
    end

    local view = vim.fn.winsaveview()
    local pattern = [[\V\<]] .. vim.fn.escape(word, [[\/]]) .. [[\>]]
    local replacement = vim.fn.escape(input, [[\/&~]])
    vim.cmd('keeppatterns %s/' .. pattern .. '/' .. replacement .. '/gIe')
    vim.fn.winrestview(view)
  end)
end, { desc = 'Replace word in current file' })

keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Include diagnostics from standalone linters even when no language server attaches.
keymap.set('n', '<leader>Q', '<cmd>Telescope diagnostics bufnr=0<CR>', { desc = 'Search buffer diagnostics' })
keymap.set('n', '[d', function()
  vim.diagnostic.jump { count = -1, float = true }
end, { desc = 'Previous diagnostic' })
keymap.set('n', ']d', function()
  vim.diagnostic.jump { count = 1, float = true }
end, { desc = 'Next diagnostic' })

local hover = vim.api.nvim_create_augroup('DiagnosticHover', { clear = true })
local hover_enabled = false
keymap.set('n', '<leader>d', function()
  hover_enabled = not hover_enabled
  vim.api.nvim_clear_autocmds { group = hover }
  if hover_enabled then
    vim.api.nvim_create_autocmd('CursorHold', {
      group = hover,
      callback = function()
        if vim.bo.buftype == '' and vim.fn.pumvisible() == 0 then
          vim.diagnostic.open_float { scope = 'line', focus = false, focusable = false, source = 'if_many' }
        end
      end,
    })
  end
  vim.notify('Diagnostic hover ' .. (hover_enabled and 'on' or 'off'))
end, { desc = 'Toggle diagnostic hover' })

-- window management
keymap.set('n', '<leader>sv', '<C-w>v', { desc = '[S]plit window [V]ertically' })
keymap.set('n', '<leader>sh', '<C-w>s', { desc = '[S]plit window [H]orizontally' })
keymap.set('n', '<leader>se', '<C-w>=', { desc = 'Make [S]plits [E]qual size' })
keymap.set('n', '<leader>sx', '<cmd>close<CR>', { desc = 'close current split' })

keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
