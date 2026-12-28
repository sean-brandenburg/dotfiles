# Sean’s Neovim config

Space is the leader key. See [the shortcut checklist](KEYMAPS.md) for mappings and links to their definitions.

[init.lua](init.lua) loads [options](lua/sean/config/options.lua), [keymaps](lua/sean/config/keymaps.lua) and [autocommands](lua/sean/autocmd.lua), then bootstraps lazy.nvim. Plugin specs live in [plugins](lua/sean/plugins), with language server setup in [plugins/lsp](lua/sean/plugins/lsp).

## Go

- On leaving Insert mode, [the import helper](lua/sean/go.lua) checks gopls diagnostics for missing imports.
- Before saving, gopls organizes imports. [Conform](lua/sean/plugins/format.lua) formats the current buffer with `golangci-lint fmt` when a project config and executable are available. Otherwise it uses `gofmt`.
- After saving, [nvim-lint](lua/sean/plugins/linting.lua) prefers golangci-lint. Otherwise it runs Staticcheck or Revive when their config files are present. Config lookup starts in the file’s directory and stops at the repository root.
- `:GoLintFix` runs golangci-lint with fixes across the project. It can change other files.

## Maintenance

- Use `:Lazy` to inspect plugins and `:Lazy restore` to restore versions from [lazy-lock.json](lazy-lock.json).
- Use `:Mason` to inspect [managed tools](lua/sean/plugins/lsp/mason.lua), `:checkhealth vim.lsp` for language servers and `:ConformInfo` for formatters.
- [Tree-sitter](lua/sean/plugins/treesitter.lua) uses Neovim’s bundled parsers for Lua, Vim, Markdown and query files. Keep those parsers paired with the queries shipped by Neovim.
