-- gopls asks for inputs in one or more rounds before executing a code action.
local function prompt(field, default, callback)
  if field.error then
    vim.notify(field.error, vim.log.levels.WARN)
  end
  if field.type.kind == 'enum' then
    vim.ui.select(field.type.entries, {
      prompt = field.description,
      format_item = function(entry)
        return entry.description or entry.value
      end,
    }, function(entry)
      if entry then
        callback(entry.value)
      end
    end)
  else
    vim.ui.input({ prompt = field.description, default = default or field.default }, callback)
  end
end

return function(command, ctx)
  local client = vim.lsp.get_client_by_id(ctx.client_id)
  if not client then
    return
  end
  local buf = ctx.bufnr
  local tick = vim.api.nvim_buf_get_changedtick(buf)
  local params = { command = command.command, arguments = command.arguments }
  local answers = {}

  local function changed()
    return not vim.api.nvim_buf_is_loaded(buf) or vim.api.nvim_buf_get_changedtick(buf) ~= tick
  end

  local function execute(resolved)
    client:request('workspace/executeCommand', resolved, function(err)
      if err then
        vim.notify(err.message, vim.log.levels.ERROR)
      end
    end, buf)
  end

  local function resolve()
    if changed() then
      return vim.notify('Buffer changed. Run the Go action again.', vim.log.levels.WARN)
    end
    client:request('command/resolve', params, function(err, result)
      if err then
        return vim.notify(err.message, vim.log.levels.ERROR)
      end
      if changed() then
        return vim.notify('Buffer changed. Run the Go action again.', vim.log.levels.WARN)
      end
      local fields = result.formFields or {}
      if #fields == 0 then
        return execute(result)
      end

      local function ask(i)
        local field = fields[i]
        if not field then
          params.formAnswers = {}
          for id, value in pairs(answers) do
            table.insert(params.formAnswers, { id = id, value = value })
          end
          return resolve()
        end
        if answers[field.id] and not field.error then
          return ask(i + 1)
        end
        prompt(field, answers[field.id], function(value)
          if value then
            answers[field.id] = value
            ask(i + 1)
          end
        end)
      end
      ask(1)
    end, buf)
  end

  local provider = vim.tbl_get(client.server_capabilities, 'experimental', 'interactiveResolveProvider')
  if provider and vim.list_contains(provider.kinds, 'command') then
    resolve()
  else
    execute(params)
  end
end
