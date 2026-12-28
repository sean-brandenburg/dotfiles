# Neovim shortcuts

`Space` is the leader. Press keys in sequence unless joined by `+`. Case matters. Shortcuts use Normal mode unless marked otherwise. Visual+ includes Select mode.

Check a box to mark a shortcut for removal in the next review. Each ↗ links to its definition.

[Editing](#editing-and-modes) · [Windows](#windows) · [Search](#telescope-search) · [Diagnostics](#diagnostics) · [LSP](#language-server--attached-buffers) · [Completion](#completion--insert-mode) · [Git](#gitsigns--attached-buffers) · [Tests](#tests--neotest) · [Debugger](#debugger--dap) · [Plugin defaults](#plugin-defaults)

## Explicit mappings

### [Editing and modes](lua/sean/config/keymaps.lua)

- [ ] `jk` — **Insert** · Return to Normal mode [↗](lua/sean/config/keymaps.lua#L6)
- [ ] `Esc` — Clear search highlighting [↗](lua/sean/config/keymaps.lua#L29)
- [ ] `Space sr` — Open the rename-style prompt to replace matching whole words in this file (case-sensitive) [↗](lua/sean/config/keymaps.lua#L9)
- [ ] `Esc Esc` — **Terminal** · Return to Normal mode [↗](lua/sean/config/keymaps.lua#L64)
- [ ] `Q` — Disable the normal Q command [↗](lua/sean/config/keymaps.lua#L3)
- [ ] `Space` — **Normal, Visual+** · Disable the standalone Space motion [↗](lua/sean/config/keymaps.lua#L4)

### [Format](lua/sean/plugins/format.lua)

- [ ] `Space cf` — **Normal, Visual** · Format the buffer or selection [↗](lua/sean/plugins/format.lua#L37)

### [Windows](lua/sean/config/keymaps.lua)

- [ ] `Space sv` — Split vertically [↗](lua/sean/config/keymaps.lua#L59)
- [ ] `Space sh` — Split horizontally [↗](lua/sean/config/keymaps.lua#L60)
- [ ] `Space se` — Equalize split sizes [↗](lua/sean/config/keymaps.lua#L61)
- [ ] `Space sx` — Close the current window [↗](lua/sean/config/keymaps.lua#L62)

### [Maximizer](lua/sean/plugins/vim-maximizer.lua)

- [ ] `Space sm` — Toggle a maximized split [↗](lua/sean/plugins/vim-maximizer.lua#L7)

### [Neovim splits and tmux panes](lua/sean/plugins/tmux-navigator.lua)

- [ ] `Ctrl+h` — Move left [↗](lua/sean/plugins/tmux-navigator.lua#L14)
- [ ] `Ctrl+j` — Move down [↗](lua/sean/plugins/tmux-navigator.lua#L15)
- [ ] `Ctrl+k` — Move up [↗](lua/sean/plugins/tmux-navigator.lua#L16)
- [ ] `Ctrl+l` — Move right [↗](lua/sean/plugins/tmux-navigator.lua#L17)

### [Oil file explorer](lua/sean/plugins/oil.lua)

- [ ] `-` — Open the parent directory [↗](lua/sean/plugins/oil.lua#L24)

### [Telescope search](lua/sean/plugins/telescope.lua)

- [ ] `Space fk` — Search active keymaps [↗](lua/sean/plugins/telescope.lua#L44)
- [ ] `Space ff` — Find files [↗](lua/sean/plugins/telescope.lua#L45)
- [ ] `Space fw` — Search for the word under the cursor [↗](lua/sean/plugins/telescope.lua#L46)
- [ ] `Space Space` — Search project text interactively [↗](lua/sean/plugins/telescope.lua#L48)
- [ ] `Space fn` — Find files in the Neovim configuration [↗](lua/sean/plugins/telescope.lua#L54)

### [Telescope picker · Insert mode](lua/sean/plugins/telescope.lua)

- [ ] `Ctrl+j` — Next result [↗](lua/sean/plugins/telescope.lua#L26)
- [ ] `Ctrl+k` — Previous result [↗](lua/sean/plugins/telescope.lua#L27)

### [Sessions](lua/sean/plugins/auto-session.lua)

- [ ] `Space wr` — Restore the session for this directory [↗](lua/sean/plugins/auto-session.lua#L12)
- [ ] `Space ws` — Save the session for this directory [↗](lua/sean/plugins/auto-session.lua#L13)

### [Diagnostics](lua/sean/config/keymaps.lua)

- [ ] `Space d` — Toggle automatic line diagnostics across buffers. Off at startup. Pause on a line for 250 ms to see its diagnostics without taking focus. [↗](lua/sean/config/keymaps.lua#L42)
- [ ] `Space Q` — Search the current buffer’s diagnostics in Telescope [↗](lua/sean/config/keymaps.lua#L32)
- [ ] `[d` — Previous diagnostic with popup [↗](lua/sean/config/keymaps.lua#L33)
- [ ] `]d` — Next diagnostic with popup [↗](lua/sean/config/keymaps.lua#L36)

### [Language server · attached buffers](lua/sean/plugins/lsp/lspconfig.lua)

- [ ] `gr` — Find references in Telescope [↗](lua/sean/plugins/lsp/lspconfig.lua#L18)
- [ ] `gd` — Find definitions in Telescope [↗](lua/sean/plugins/lsp/lspconfig.lua#L19)
- [ ] `gi` — Find implementations in Telescope [↗](lua/sean/plugins/lsp/lspconfig.lua#L20)
- [ ] `Space r` — Rename symbol [↗](lua/sean/plugins/lsp/lspconfig.lua#L21)
- [ ] `K` — Show hover documentation [↗](lua/sean/plugins/lsp/lspconfig.lua#L22)

### [Completion · Insert mode](lua/sean/plugins/nvim-cmp.lua)

- [ ] `Enter` — Confirm completion, selecting the first suggestion if needed [↗](lua/sean/plugins/nvim-cmp.lua#L40)
- [ ] `Ctrl+k` — Previous suggestion [↗](lua/sean/plugins/nvim-cmp.lua#L42)
- [ ] `Shift+Tab` — Previous suggestion [↗](lua/sean/plugins/nvim-cmp.lua#L43)
- [ ] `Ctrl+j` — Next suggestion [↗](lua/sean/plugins/nvim-cmp.lua#L44)
- [ ] `Tab` — Next suggestion [↗](lua/sean/plugins/nvim-cmp.lua#L45)

### [Git tools · Snacks](lua/sean/plugins/snacks.lua)

- [ ] `Space lg` — Open LazyGit [↗](lua/sean/plugins/snacks.lua#L19)
- [ ] `Space go` — Open the current code in the remote repository [↗](lua/sean/plugins/snacks.lua#L20)

### [Gitsigns · attached buffers](lua/sean/plugins/gitsigns.lua)

- [ ] `]h` — Next changed hunk [↗](lua/sean/plugins/gitsigns.lua#L42)
- [ ] `[h` — Previous changed hunk [↗](lua/sean/plugins/gitsigns.lua#L45)
- [ ] `Space gb` — Toggle the left-hand Git blame column. It scrolls with your code and groups lines by commit. Use the same shortcut in either pane to close it. [↗](lua/sean/plugins/gitsigns.lua#L48)

### [Tests · Neotest](lua/sean/plugins/neotest.lua)

- [ ] `Space tl` — Repeat the last test run [↗](lua/sean/plugins/neotest.lua#L27)
- [ ] `Space tr` — Run the nearest test [↗](lua/sean/plugins/neotest.lua#L34)
- [ ] `Space td` — Debug the nearest test [↗](lua/sean/plugins/neotest.lua#L41)
- [ ] `Space tf` — Run tests in the current file [↗](lua/sean/plugins/neotest.lua#L48)
- [ ] `Space ts` — Toggle the test summary [↗](lua/sean/plugins/neotest.lua#L55)

### [Debugger · DAP](lua/sean/plugins/debug.lua)

Press `Space x` to see all debugger shortcuts in which-key.

- [ ] `Space xc` — Start or continue debugging [↗](lua/sean/plugins/debug.lua#L23)
- [ ] `Space xi` — Step into [↗](lua/sean/plugins/debug.lua#L24)
- [ ] `Space xn` — Step over to the next line [↗](lua/sean/plugins/debug.lua#L25)
- [ ] `Space xo` — Step out [↗](lua/sean/plugins/debug.lua#L26)
- [ ] `Space xb` — Toggle a breakpoint [↗](lua/sean/plugins/debug.lua#L27)
- [ ] `Space xB` — Set a conditional breakpoint [↗](lua/sean/plugins/debug.lua#L28)
- [ ] `Space xu` — Toggle the debugger UI [↗](lua/sean/plugins/debug.lua#L49)

### [Alpha · startup dashboard only](lua/sean/plugins/alpha.lua)

- [ ] `-` — Open Oil [↗](lua/sean/plugins/alpha.lua#L22)
- [ ] `Space ff` — Find files [↗](lua/sean/plugins/alpha.lua#L23)
- [ ] `Space Space` — Search project text [↗](lua/sean/plugins/alpha.lua#L24)
- [ ] `Space wr` — Restore the session for this directory [↗](lua/sean/plugins/alpha.lua#L25)
- [ ] `q` — Quit all windows [↗](lua/sean/plugins/alpha.lua#L26)

## Plugin defaults

These are additional shortcuts supplied by installed plugins. Check a group to disable it or annotate the individual keys you want to remove. This section covers common editing and tool windows. It excludes the full Neovim command set and transient menus.

### Editing

- [ ] `gc` / `gcc` — [Comment](lua/sean/plugins/comments.lua) · Toggle line comments for a motion or current line. Visual `gc` toggles the selection. Operator-pending `gc` selects a comment.
- [ ] `gb` / `gbc` — Toggle block comments for a motion or current line. Visual `gb` toggles the selection.
- [ ] `a` / `i` — [mini.ai](lua/sean/plugins/mini.lua) · Visual and operator-pending · Around or inside a text object.

### Oil file explorer

[Oil configuration](lua/sean/plugins/oil.lua) · These keys apply inside a directory listing.

- [ ] `Enter` / `Ctrl+s` / `Ctrl+h` — Open here, in a vertical split or in a horizontal split. Inside Oil, `Ctrl+h` takes precedence over pane navigation.
- [ ] `Ctrl+p` — Preview the selected entry.
- [ ] `-` / `_` — Open the parent or the working directory.

### Telescope picker

[Telescope configuration](lua/sean/plugins/telescope.lua) · Both picker modes unless marked. Insert overrides are listed in the explicit mappings above.

- [ ] `Enter` / `Ctrl+x` / `Ctrl+v` / `Ctrl+t` — Open here, in a horizontal split, in a vertical split or in a tab.
- [ ] `Tab` / `Shift+Tab` — Toggle selection and move forward or backward.
- [ ] `Up` / `Down` — Move through results. Insert also has `Ctrl+p` / `Ctrl+n`. Normal also has `k` / `j`.
- [ ] `H` / `M` / `L` / `gg` / `G` — Normal · Jump to the top, middle or bottom of results.
- [ ] `Ctrl+u` / `Ctrl+d` / `Ctrl+f` — Scroll the preview up, down or left. Normal `Ctrl+k` scrolls right.
- [ ] `PageUp` / `PageDown` / `Alt+f` / `Alt+k` — Scroll results up, down, left or right.
- [ ] `Ctrl+q` / `Alt+q` — Normal · Send all or selected entries to quickfix. Insert uses only `Alt+q` for selected entries.
- [ ] `Ctrl+r` then `Ctrl+w`, `Ctrl+a`, `Ctrl+f` or `Ctrl+l` — Insert · Paste the original word, WORD, filename or line.
- [ ] `Ctrl+l` / `Ctrl+w` — Insert · Complete a tag or delete a word.
- [ ] `Ctrl+/` or `Ctrl+_` / `?` — Show picker help in Insert or Normal mode.
- [ ] `Ctrl+c` / `Esc` — Close from Insert or Normal mode respectively.

### Git blame column

[Gitsigns configuration](lua/sean/plugins/gitsigns.lua) · Move left into the column with `Ctrl+h` to inspect a commit.

- [ ] `Enter` — Open the commit action menu.
- [ ] `s` / `S` — Show the commit in a split or tab.
- [ ] `d` — Open a diff in a new tab.
- [ ] `r` / `R` — Show blame at the commit or its parent.

### Neotest summary and debugger windows

[Neotest configuration](lua/sean/plugins/neotest.lua) · Inside the test summary opened with `Space ts`.

- [ ] `Enter` / `e` — Expand a node or all descendants.
- [ ] `P` / `<` / `>` — Parent, previous sibling or next sibling.
- [ ] `r` / `d` / `u` / `w` — Run, debug, stop or watch a test.
- [ ] `o` / `O` / `a` / `i` — Show output, show short output, attach or jump to source.
- [ ] `m` / `M` / `R` / `D` — Mark, clear marks, run marked or debug marked.
- [ ] `t` / `T` — Set or clear the target.
- [ ] `J` / `K` / `?` — Next failure, previous failure or help.

[Debugger configuration](lua/sean/plugins/debug.lua) · Available actions vary by DAP UI panel.

- [ ] `Enter` / `o` / `d` / `e` — Expand, open, remove or edit an item.
- [ ] `r` / `t` / `w` — Send to the REPL, toggle or watch.
- [ ] `q` / `Esc` — Close a floating debugger window.

## Verify a shortcut before pruning

Open the relevant buffer or plugin window and press `Space fk` to search active mappings. Use `:verbose nmap <Space>xc` to see which mapping currently wins. Use `:verbose imap`, `:verbose xmap` or `:verbose tmap` for Insert, Visual or Terminal mode. For example, `:verbose nmap gr` shows your references shortcut alongside Neovim’s built-in `gr` mappings.
