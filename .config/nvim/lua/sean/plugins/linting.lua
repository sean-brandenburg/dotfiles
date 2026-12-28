return {
  'mfussenegger/nvim-lint',
  event = { 'BufReadPre', 'BufNewFile' },
  config = function()
    local lint = require 'lint'
    local go = require 'sean.go'

    local config_file = require('sean.project').config
    local custom = require 'sean.config.linters'
    for name, rule in pairs(custom) do
      lint.linters[name] = {
        cmd = rule.command,
        args = rule.args or {},
        append_fname = rule.append_fname,
        stream = rule.stream or 'both',
        ignore_exitcode = true,
        parser = rule.parser or require('lint.parser').from_pattern('^(.+):(%d+):(%d+):%s*(.+)$', { 'file', 'lnum', 'col', 'message' }, nil, { source = name }),
      }
    end

    local revive_configs = { 'revive.toml', '.revive.toml' }

    -- Type-check the package so references to sibling files resolve.
    local function go_target()
      return vim.fs.root(0, 'go.mod') and '.' or vim.api.nvim_buf_get_name(0)
    end

    lint.linters.staticcheck = function()
      local linter = vim.deepcopy(require 'lint.linters.staticcheck')
      linter.append_fname = false
      table.insert(linter.args, go_target())
      return linter
    end

    -- Keep nvim-lint's version-specific JSON flags and serialize concurrent project runs.
    lint.linters.golangcilint = function()
      local linter = vim.deepcopy(require 'lint.linters.golangcilint')
      -- The built-in linter caches its first module lookup across buffers.
      linter.args[#linter.args] = go_target()
      table.insert(linter.args, 2, '--allow-serial-runners')
      local config = go.golangci(0)
      if config then
        table.insert(linter.args, 2, '--config=' .. config)
      end
      return linter
    end

    lint.linters.revive = function()
      local linter = vim.deepcopy(require 'lint.linters.revive')
      local config = config_file(0, revive_configs)
      if config then
        vim.list_extend(linter.args, { '-config', config })
      end
      return linter
    end

    local function go_linters()
      -- Prefer the aggregate config so its enabled checks don't run twice.
      if go.golangci(0) and vim.fn.executable 'golangci-lint' == 1 then
        return { 'golangcilint' }
      end
      local names = {}
      if config_file(0, 'staticcheck.conf') then
        table.insert(names, 'staticcheck')
      end
      if config_file(0, revive_configs) then
        table.insert(names, 'revive')
      end
      return names
    end

    lint.linters_by_ft = {
      javascript = { 'eslint_d' },
      typescript = { 'eslint_d' },
      javascriptreact = { 'eslint_d' },
      typescriptreact = { 'eslint_d' },
      svelte = { 'eslint_d' },
      python = { 'pylint' },
      ruby = { 'rubocop' },
    }

    local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })

    vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
      group = lint_augroup,
      callback = function(ev)
        if vim.bo.buftype ~= '' then
          return
        end
        local opts = {
          filter = function(linter)
            local cmd = type(linter.cmd) == 'function' and linter.cmd() or linter.cmd
            return vim.fn.executable(cmd) == 1
          end,
        }
        if ev.event == 'BufWritePost' then
          for name, rule in pairs(custom) do
            if rule.filetype == vim.bo.filetype then
              local marker = config_file(ev.buf, rule.detect)
              if marker and vim.fn.executable(rule.command) == 1 then
                lint.try_lint(name, { cwd = vim.fs.dirname(marker) })
              else
                vim.diagnostic.reset(lint.get_namespace(name), ev.buf)
                if marker then
                  vim.notify_once('Linter not found: ' .. rule.command, vim.log.levels.WARN)
                end
              end
            end
          end
        end
        if vim.bo.filetype == 'go' then
          -- Go tools read files from disk. Run once after formatting and writing.
          if ev.event == 'InsertLeave' or vim.bo.modified or vim.fn.filereadable(vim.api.nvim_buf_get_name(0)) == 0 then
            return
          end
          opts.cwd = vim.fn.expand '%:p:h'
          return lint.try_lint(go_linters(), opts)
        end
        lint.try_lint(nil, opts)
      end,
    })
  end,
}
