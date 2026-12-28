local go = require 'sean.go'

local function fix_go_project()
  local config = go.golangci(0)
  if not config then
    return vim.notify('No golangci-lint config found for this file', vim.log.levels.WARN)
  end
  if vim.fn.executable 'golangci-lint' == 0 then
    return vim.notify('Install golangci-lint with Mason first', vim.log.levels.WARN)
  end
  local root = vim.fs.dirname(config)
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].modified and vim.fs.relpath(root, vim.api.nvim_buf_get_name(buf)) then
      return vim.notify('Save your project edits before running GoLintFix', vim.log.levels.WARN)
    end
  end

  vim.system(
    { 'golangci-lint', 'run', '--config', config, '--fix', '--allow-serial-runners', './...' },
    { cwd = root, text = true },
    vim.schedule_wrap(function(result)
      vim.cmd.checktime()
      if result.code ~= 0 then
        vim.notify(vim.trim(result.stderr .. '\n' .. result.stdout), vim.log.levels.WARN)
      else
        vim.notify('Finished golangci-lint fixes in ' .. root)
      end
    end)
  )
end

return {
  'stevearc/conform.nvim',
  lazy = false,
  keys = {
    {
      '<leader>cf',
      function()
        require('conform').format { async = true, lsp_format = 'fallback' }
      end,
      mode = { 'n', 'x' },
      desc = 'Format buffer or selection',
    },
  },
  opts = {
    format_on_save = function(bufnr)
      if vim.bo[bufnr].filetype == 'go' then
        if go.organize_imports(bufnr) == false then
          return { timeout_ms = 1000, formatters = { 'gofmt' } }
        end
      end
      local disable_lsp = { c = true, cpp = true }
      return {
        timeout_ms = 1000,
        lsp_format = disable_lsp[vim.bo[bufnr].filetype] and 'never' or 'fallback',
      }
    end,
    formatters = {
      -- Conform pipes only this buffer through golangci-lint fmt --stdin.
      ['golangci-lint'] = function(buf)
        local config = go.golangci(buf)
        if config then
          return {
            append_args = { '--config', config },
            cwd = function()
              return vim.fs.dirname(vim.api.nvim_buf_get_name(buf))
            end,
          }
        end
      end,
    },
    formatters_by_ft = {
      go = function(buf)
        if go.golangci(buf) and vim.fn.executable 'golangci-lint' == 1 then
          return { 'golangci-lint' }
        end
        return { 'gofmt' }
      end,
      lua = { 'stylua' },
      javascript = { 'prettierd', 'prettier', stop_after_first = true },
    },
  },
  config = function(_, opts)
    require('conform').setup(opts)
    vim.api.nvim_create_autocmd({ 'InsertLeave', 'DiagnosticChanged' }, {
      group = vim.api.nvim_create_augroup('GoImports', { clear = true }),
      pattern = '*.go',
      callback = go.add_missing_imports,
    })
    vim.api.nvim_create_autocmd('BufWritePost', {
      group = 'GoImports',
      pattern = '*.go',
      callback = go.after_save,
    })
    vim.api.nvim_create_user_command('GoLintFix', fix_go_project, { desc = 'Apply golangci-lint fixes across the project' })
  end,
}
