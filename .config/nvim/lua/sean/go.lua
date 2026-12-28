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

function M.golangci(buf)
  return M.config(buf, { '.golangci.yml', '.golangci.yaml', '.golangci.toml', '.golangci.json' })
end

local api = vim.api
local method = 'textDocument/codeAction'

local function params(buf, kind, diagnostics)
  local start = { line = 0, character = 0 }
  return {
    textDocument = vim.lsp.util.make_text_document_params(buf),
    range = { start = start, ['end'] = start },
    context = { only = { kind }, diagnostics = diagnostics or {} },
  }
end

-- Called synchronously by Conform before it reads the buffer for formatting.
function M.organize_imports(buf)
  vim.b[buf].go_import_tick = nil
  local client = vim.lsp.get_clients({ bufnr = buf, name = 'gopls', method = method })[1]
  if not client then
    return
  end

  local tick = api.nvim_buf_get_changedtick(buf)
  local response = client:request_sync(method, params(buf, 'source.organizeImports'), 800, buf)
  local action = response and response.result and response.result[1]
  if action and action.edit and api.nvim_buf_get_changedtick(buf) == tick then
    vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
  end
end

-- Diagnostics can arrive after InsertLeave. Only fix the revision we just left.
function M.add_missing_imports(ev)
  local buf = ev.buf
  if vim.bo[buf].filetype ~= 'go' or not vim.bo[buf].modified or not vim.bo[buf].modifiable then
    return
  end
  local tick = api.nvim_buf_get_changedtick(buf)
  if ev.event == 'InsertLeave' then
    vim.b[buf].go_import_tick = tick
  end
  if vim.b[buf].go_import_tick ~= tick or vim.b[buf].go_import_request == tick then
    return
  end

  local client = vim.lsp.get_clients({ bufnr = buf, name = 'gopls', method = method })[1]
  if not client then
    return
  end
  local diagnostics = {}
  local ns = vim.lsp.diagnostic.get_namespace(client.id)
  for _, diagnostic in ipairs(vim.diagnostic.get(buf, { namespace = ns })) do
    if diagnostic.code == 'UndeclaredName' then
      table.insert(diagnostics, diagnostic.user_data.lsp)
    end
  end
  if #diagnostics == 0 then
    return
  end

  vim.b[buf].go_import_request = tick
  client:request(method, params(buf, 'quickfix', diagnostics), function(err, actions)
    if not api.nvim_buf_is_loaded(buf) or vim.b[buf].go_import_request ~= tick then
      return
    end
    vim.b[buf].go_import_request = nil
    if
      err
      or not actions
      or vim.b[buf].go_import_tick ~= tick
      or api.nvim_buf_get_changedtick(buf) ~= tick
      or api.nvim_get_current_buf() ~= buf
      or api.nvim_get_mode().mode ~= 'n'
      or not vim.bo[buf].modifiable
    then
      return
    end

    -- Fixes can overlap in the import block. Wait for fresh diagnostics between edits.
    for _, action in ipairs(actions) do
      if action.edit and action.title:match '^Add import:' then
        vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
        vim.b[buf].go_import_tick = api.nvim_buf_get_changedtick(buf)
        break
      end
    end
  end, buf)
end

return M
