local api = vim.api
local blame_win, source_win
local opening = false

local function toggle_blame()
  if opening then
    return
  end

  local win = api.nvim_get_current_win()
  if blame_win and api.nvim_win_is_valid(blame_win) and vim.bo[api.nvim_win_get_buf(blame_win)].filetype == 'gitsigns-blame' then
    api.nvim_win_close(blame_win, true)
    if win == source_win or win == blame_win then
      return
    end
  end

  -- Gitsigns opens a scroll-bound column to the left. Keep editing focus on the code.
  opening = true
  require('gitsigns').blame({}, function(err)
    opening = false
    if err then
      vim.notify(tostring(err), vim.log.levels.WARN)
      return
    end
    if vim.bo.filetype == 'gitsigns-blame' then
      blame_win, source_win = api.nvim_get_current_win(), win
      vim.keymap.set('n', '<leader>gb', toggle_blame, { buffer = true, desc = 'Close Git blame' })
      if api.nvim_win_is_valid(win) then
        api.nvim_set_current_win(win)
      end
    end
  end)
end

return {
  'lewis6991/gitsigns.nvim',
  event = { 'BufReadPre', 'BufNewFile' },
  opts = {
    on_attach = function(bufnr)
      local gs = require 'gitsigns'
      vim.keymap.set('n', ']h', function()
        gs.nav_hunk 'next'
      end, { buffer = bufnr, desc = 'Next hunk' })
      vim.keymap.set('n', '[h', function()
        gs.nav_hunk 'prev'
      end, { buffer = bufnr, desc = 'Previous hunk' })
      vim.keymap.set('n', '<leader>gb', toggle_blame, { buffer = bufnr, desc = 'Toggle Git blame gutter' })
    end,
  },
}
