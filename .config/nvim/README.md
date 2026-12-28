# Sean’s Neovim config

Space is the leader key. Press `Space fk` to search active shortcuts.

[init.lua](init.lua) loads [options](lua/sean/config/options.lua), [keymaps](lua/sean/config/keymaps.lua) and [autocommands](lua/sean/autocmd.lua), then bootstraps lazy.nvim. Plugin specs live in [plugins](lua/sean/plugins), with language server setup in [plugins/lsp](lua/sean/plugins/lsp).

Use `Space e` to toggle the project tree in a left sidebar. Press `-` in an editing window to open the parent directory in Oil.

## Refactoring

Use `Space r` for LSP symbol rename and `Space ca` for code actions on the cursor or selection. Available actions depend on the language server and context.

`Space R` opens a project replacement preview with the word under the cursor. The search starts at the Git root, falling back to the Go module or working directory. Edit the search and replacement fields, then return to Normal mode. Inside the preview, `Space l` applies one line and `Space r` applies all matches to disk. Clear `-F -w` for regex searches without whole-word matching.

## Go

- `Space tr` runs the nearest test and `Space tf` runs the current file. Both allow Go to reuse cached results. `Space tR` runs the nearest test with `-race -count=1`. Use `Space tl` to repeat the last run with its original flags.
- On the `struct` keyword, open `Space ca` and choose **Add struct tags** or **Remove struct tags**. Enter keys such as `json,yaml`. When adding tags, choose a naming style. Select individual fields first to limit the change.
- On a concrete type declaration, open `Space ca` and choose **Add methods to … to implement an interface**. Enter a qualified name such as `io.Reader` or `net/http.Handler`, then fill in the generated method bodies.
- `Space ta` switches between source and test files. A missing counterpart opens as a new buffer and is created only when saved.
- Automatic imports compare package path endings, ignoring Go version suffixes such as `/v2`. When several paths match, choose one or cancel. Package names that differ from their directory names may need manual selection.
- On leaving Insert mode, [the import helper](lua/sean/go.lua) checks gopls diagnostics for missing imports.
- Before saving, gopls organizes imports. If the proposed edit has an ambiguous import, the save uses `gofmt` alone and prompts you afterward. Save again to write the selected import. [Conform](lua/sean/plugins/format.lua) formats the current buffer with `golangci-lint fmt` when a project config and executable are available. Otherwise it uses `gofmt`.
- After saving, [nvim-lint](lua/sean/plugins/linting.lua) prefers golangci-lint. Otherwise it runs Staticcheck or Revive when their config files are present. Config lookup starts in the file’s directory and stops at the repository root.
- `:GoLintFix` runs golangci-lint with fixes across the project. It can change other files.

## Custom linters

Copy the example in [linters.lua](lua/sean/config/linters.lua) and restart Neovim. Each matching rule runs after save alongside the standard linters. The nearest marker file determines the working directory, up to the Git root. Only commands configured in your dotfiles run. Marker contents are never executed by this configuration.

The command receives the configured arguments followed by the absolute filename unless `append_fname = false`. The default parser reads `path:line:column: message` from stdout and stderr, with one-based positions and paths relative to the marker directory or absolute. For other formats supply an nvim-lint `parser` function. Only diagnostics for the saved buffer are shown.

## Maintenance

- Use `:Lazy` to inspect plugins and `:Lazy restore` to restore versions from [lazy-lock.json](lazy-lock.json).
- Use `:Mason` to inspect [managed tools](lua/sean/plugins/lsp/mason.lua), `:checkhealth vim.lsp` for language servers and `:ConformInfo` for formatters.
- [Tree-sitter](lua/sean/plugins/treesitter.lua) uses Neovim’s bundled parsers for Lua, Vim, Markdown and query files. Keep those parsers paired with the queries shipped by Neovim.
