local M = {}
local config = require('sean.project').config

function M.golangci(buf)
  return config(buf, { '.golangci.yml', '.golangci.yaml', '.golangci.toml', '.golangci.json' })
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

function M.alternate()
  local file = api.nvim_buf_get_name(0)
  if not file:match '%.go$' then
    return
  end
  local target = file:match '_test%.go$' and file:gsub('_test%.go$', '.go') or file:gsub('%.go$', '_test.go')
  vim.cmd.edit { args = { target } }
end

local function packages(buf)
  return { command = 'gopls.list_known_packages', arguments = { { URI = vim.uri_from_bufnr(buf) } } }
end

local function current(buf, tick)
  return api.nvim_get_current_buf() == buf and api.nvim_buf_get_changedtick(buf) == tick and vim.bo[buf].modifiable
end

local function choose(client, buf, tick, paths)
  vim.ui.select(paths, { prompt = 'Import Go package' }, function(path)
    if not current(buf, tick) then
      return
    end
    if not path then
      vim.b[buf].go_import_cancelled = tick
      return
    end
    client:request('workspace/executeCommand', {
      command = 'gopls.add_import',
      arguments = { { URI = vim.uri_from_bufnr(buf), ImportPath = path } },
    }, function(err)
      if err then
        vim.notify(err.message, vim.log.levels.WARN)
      elseif api.nvim_buf_is_loaded(buf) then
        vim.b[buf].go_import_tick = api.nvim_buf_get_changedtick(buf)
      end
    end, buf)
  end)
end

-- gopls returns only its preferred quick fix, even when multiple paths match.
local function candidates(path, known)
  local function name(p)
    return p:match '([^/]+)/v%d+$' or p:match '[^/]+$'
  end
  local paths = { path }
  local wanted = name(path)
  for _, other in ipairs(known) do
    if other ~= path and name(other) == wanted then
      table.insert(paths, other)
    end
  end
  return paths
end

-- Organize Imports can independently guess a package during a quick save.
-- Check additions before applying the edit, leaving existing imports alone.
local function safe_to_organize(client, buf, edit)
  local uri = vim.uri_from_bufnr(buf)
  local changes = edit.documentChanges or { { edits = edit.changes[uri] } }
  local known
  for _, change in ipairs(changes) do
    for _, text in ipairs(change.edits) do
      for path in text.newText:gmatch '"([^"\n]+)"' do
        if not known then
          local response = client:request_sync('workspace/executeCommand', packages(buf), 500, buf)
          known = response and response.result and response.result.Packages
          if not known then
            return false
          end
        end
        if vim.tbl_contains(known, path) then
          local paths = candidates(path, known)
          if #paths > 1 then
            if vim.b[buf].go_import_cancelled ~= api.nvim_buf_get_changedtick(buf) then
              vim.b[buf].go_import_choices = paths
            end
            return false
          end
        end
      end
    end
  end
  return true
end

-- Wait until formatting and the write finish before opening the picker.
function M.after_save(ev)
  local buf = ev.buf
  local paths = vim.b[buf].go_import_choices
  if not paths then
    return
  end
  vim.b[buf].go_import_choices = nil
  local tick = api.nvim_buf_get_changedtick(buf)
  vim.schedule(function()
    if current(buf, tick) and api.nvim_get_mode().mode == 'n' then
      local client = vim.lsp.get_clients({ bufnr = buf, name = 'gopls' })[1]
      if client then
        choose(client, buf, tick, paths)
      end
    end
  end)
end

function M.organize_imports(buf)
  vim.b[buf].go_import_choices = nil
  vim.b[buf].go_import_tick = nil
  local client = vim.lsp.get_clients({ bufnr = buf, name = 'gopls', method = method })[1]
  if not client then
    return
  end

  local tick = api.nvim_buf_get_changedtick(buf)
  local response = client:request_sync(method, params(buf, 'source.organizeImports'), 800, buf)
  local action = response and response.result and response.result[1]
  if action and action.edit then
    if not safe_to_organize(client, buf, action.edit) or api.nvim_buf_get_changedtick(buf) ~= tick then
      return false
    end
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

  local function active()
    return current(buf, tick) and vim.b[buf].go_import_tick == tick and api.nvim_get_mode().mode == 'n'
  end

  vim.b[buf].go_import_request = tick
  client:request(method, params(buf, 'quickfix', diagnostics), function(err, actions)
    if not api.nvim_buf_is_loaded(buf) or vim.b[buf].go_import_request ~= tick then
      return
    end
    local fixes = {}
    for _, action in ipairs(actions or {}) do
      local path = action.edit and action.title:match '^Add import:.-"([^"]+)"'
      if path then
        table.insert(fixes, { path = path, edit = action.edit })
      end
    end
    if err or #fixes == 0 or not active() then
      vim.b[buf].go_import_request = nil
      return
    end

    client:request('workspace/executeCommand', packages(buf), function(error, result)
      if not api.nvim_buf_is_loaded(buf) or vim.b[buf].go_import_request ~= tick then
        return
      end
      vim.b[buf].go_import_request = nil
      if error or not result or not result.Packages or not active() then
        return
      end
      -- Fixes can overlap in the import block. Wait for fresh diagnostics between edits.
      local ambiguous
      for _, fix in ipairs(fixes) do
        local paths = candidates(fix.path, result.Packages)
        if #paths == 1 then
          vim.lsp.util.apply_workspace_edit(fix.edit, client.offset_encoding)
          vim.b[buf].go_import_tick = api.nvim_buf_get_changedtick(buf)
          return
        end
        ambiguous = ambiguous or paths
      end
      vim.b[buf].go_import_tick = nil
      choose(client, buf, tick, ambiguous)
    end, buf)
  end, buf)
end

return M
