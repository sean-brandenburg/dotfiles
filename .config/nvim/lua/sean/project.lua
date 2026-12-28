local M = {}

-- Resolve from the buffer so nested modules work even when Neovim starts elsewhere.
function M.config(buf, names)
  local dir = vim.fs.dirname(vim.api.nvim_buf_get_name(buf))
  if not dir or dir == '' then
    return
  end
  local repo = vim.fs.root(dir, '.git')
  return vim.fs.find(names, { path = dir, upward = true, type = 'file', stop = repo and vim.fs.dirname(repo) })[1]
end

return M
