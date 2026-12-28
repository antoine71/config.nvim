# Neovim cheat sheet

[Buffers and windows](#buffers-and-windows) · [Navigation](#navigation) · [Editing](#editing) · [Multicursor editing](#multicursor-editing) · [Incremental selection](#incremental-selection) · [Surrounds](#surrounds) · [LSP and diagnostics](#lsp-and-diagnostics) · [Debugging](#debugging) · [Git](#git) · [Configuration](#configuration) · [Troubleshooting](#troubleshooting)

Shortcuts work in **Normal mode** unless otherwise noted.
For `Ctrl+w s`, press `Ctrl+w`, release both keys, then press `s`.
In this configuration, **`<leader>` is the spacebar**.

Pause for 500 ms after a prefix to see the available shortcuts in mini.clue.
Try `<leader>` or `g` in Normal or Visual mode, `[`, `]` or `Ctrl+w` in Normal mode, or `Ctrl+x` in Insert mode.

## Buffers and windows

A **buffer** holds text in memory. A **window** displays a buffer.
A **tab page** groups one or more windows.

### Managing buffers

| Action | Command |
| --- | --- |
| List buffers and their numbers | `:ls` or `:buffers` |
| Show buffer N | `:buffer N` |
| Switch to the previous or next buffer | `[b` / `]b` |
| Switch to the first or last buffer | `[B` / `]B` |
| Create an empty buffer in the current window | `<leader>n` (custom) |

Delete a buffer with mini.bufremove to keep your window layout intact.
Use `<leader>bd` for the current buffer or `<leader>bD` to discard unsaved changes without prompting.

### Managing windows

| Action | Shortcut |
| --- | --- |
| Split horizontally or vertically, keeping the same buffer | `Ctrl+w s` / `Ctrl+w v` |
| Open an empty buffer below or above, depending on `splitbelow` | `<leader>s` (custom) |
| Open an empty buffer on the left or right, depending on `splitright` | `<leader>v` (custom) |
| Move the window to the far left or right | `Ctrl+w H` / `Ctrl+w L` |
| Move the window to the bottom or top | `Ctrl+w J` / `Ctrl+w K` |
| Increase or decrease the window height | `Ctrl+w +` / `Ctrl+w -` |
| Make all windows the same size | `Ctrl+w =` |
| Close the current window | `Ctrl+w q`, `:quit` or `<leader>q` (custom) |
| Close all other windows in the current tab | `Ctrl+w o`, `:only` or `<leader>o` (custom) |

To adjust the height by several lines, type a number before the shortcut.
For example, `5 Ctrl+w +` adds five lines.

### Scrolling and folding

| Action | Shortcut |
| --- | --- |
| Scroll to position the cursor line at the top, center, or bottom | `zt` / `zz` / `zb` |
| Toggle the current fold | `za` |
| Close or open a fold | `zc` / `zo` |
| Close or open all folds | `zM` / `zR` |

## Navigation

### Files and search

| Action | Command |
| --- | --- |
| Open mini.files with the current file selected | `<leader>e` (custom) |
| Open mini.files in the working directory | `<leader>E` (custom) |
| Find files | `<leader>ff` (custom) |
| Search file contents as you type | `<leader>fg` (custom) |
| Search for the word under the cursor | `<leader>fw` (custom) |
| Find an open buffer | `<leader>fb` (custom) |
| Search help tags | `<leader>fh` (custom) |
| Search the quickfix list with mini.pick | `<leader>fq` (custom) |
| Resume the last mini.pick session | `<leader>r` (custom) |

In mini.files, use `j` and `k` to select an entry, `l` to open it, `h` to go up a directory and `q` to close the explorer.

### Sending search results to the quickfix list

Use these shortcuts while mini.pick is open.

| Action | Shortcut |
| --- | --- |
| Mark all matching results | `Ctrl+a` |
| Mark or unmark the current result | `Ctrl+x` |
| Send marked results to the quickfix list | `Alt+Enter` |

### History and result lists

| List | Show | Previous | Next |
| --- | --- | --- | --- |
| Jump list | `:jumps` | `Ctrl+o` | `Ctrl+i` |
| Change list | `:changes` | `g;` | `g,` |
| Quickfix list (errors, search results, references) | `:copen` | `[q` or `:cprev` | `]q` or `:cnext` |
| Location list for the current window | `:lopen` | `[l` or `:lprev` | `]l` or `:lnext` |

Use `:oldfiles` to find previously opened files.

### Declarations and tags

| Action | Command |
| --- | --- |
| Find the local declaration of the word under the cursor | `gd` |
| Search for the declaration from the start of the file | `gD` |
| Jump to the tag under the cursor | `Ctrl+]` |
| Open the tag in a new window | `Ctrl+w ]` |
| Return to the previous position in the tag stack | `Ctrl+t` |
| Show the tag stack | `:tags` |

The language server can provide definitions for tag commands.
To query the server directly, use the [LSP shortcuts](#lsp-and-diagnostics).

## Editing

### Search and replace

After searching with `/word`, use the last search pattern to act on the match
under the cursor or the next match.

| Action | Command |
| --- | --- |
| Select the match in Visual mode | `gn` |
| Change the match | `cgn` |
| View help on search patterns | `:help pattern` |

To replace matches one at a time, type `cgn`, enter the replacement text,
then press `Esc`. Press `.` to repeat the change or `n` to skip a match.

### Insert mode completion

| Action | Shortcut |
| --- | --- |
| Trigger LSP completion | `Ctrl+Space` (custom) |
| Trigger omni completion | `Ctrl+x Ctrl+o` |
| Move down or up through suggestions | `Ctrl+n` / `Ctrl+p` |
| Accept the suggestion | `Ctrl+y` |
| Cancel completion | `Ctrl+e` |

### Automatic pairs

In Insert mode, type `(` to insert `()` with the cursor between the parentheses.
Type `)` to move past the closing parenthesis or press `Backspace` inside
the empty pair to remove both characters. mini.pairs also handles square
brackets, braces, quotes and backticks.

### Splitting and joining arguments

Place the cursor inside `draw(x, y, color)` and press `gS` to put each argument on its own line.
Press `gS` again inside the parentheses to join the arguments. mini.splitjoin also works with square brackets and braces.

### Spelling

For spelling suggestions, press `z=` in Normal mode
or `Ctrl+x Ctrl+s` in Insert mode.

## Multicursor editing

In Neovim 0.13, place the cursor on a word and press `zq*` to mark its occurrences.
Press `gvc`, type the replacement, then press `Esc` and `Ctrl+l` to finish.

| Action | Shortcut |
| --- | --- |
| Add or remove a cursor at the current position | `Q` |
| Place a cursor on each occurrence of the current word | `zq*` |
| Place a cursor on each match of the last search | `zqn` |
| Place a cursor on each word from here to the end of the buffer | `zqw` |
| Place a cursor on each selected line at the current column | `Q` in Visual mode |
| Toggle synchronized movement (follow mode) | `q=` |
| Jump to the next cursor | `]C` |
| Jump to the previous cursor | `[C` |
| Clear all multicursors in the current buffer | `Ctrl+l` |
| Restore the previous multicursors and primary cursor position | `gQ` |
| Add or remove a cursor at the click position | `Ctrl+left click` |

To limit `zq*`, `zqn` or `zqw` to part of the buffer, select it first.
For example, `vipzqw` places a cursor on each word in the current paragraph.

For more details, see `:help multicursor`.

## Incremental selection

Press `v` to enter Visual mode, then use `an` and `in` to adjust the selection
one syntax node at a time.

| Action | Visual mode |
| --- | --- |
| Expand to the parent node | `an` |
| Shrink to the previously selected child, or the first child if there is no history | `in` |
| Expand or shrink by two levels | `2an` / `2in` |
| Select the previous or next node | `[n` / `]n` |
| Extend the selection to include the previous or next node | `[N` / `]N` |

For example, place the cursor on the `a` in the Lua call `print(value)`.
Press `van` to select `value`, then `an` to select `(value)` and `an` again
to select `print(value)`. Press `in` to return to `(value)`.

In `print(value, other)`, select `value` with `van`, then press `]n` to select
`other`. Press `[n` to return to `value`.
From `value`, press `]N` to select `value, other`. Starting from `other`,
press `[N` to select the same range.

Neovim uses Tree-sitter when a parser is available. Otherwise, it asks
the language server for selection ranges if supported.
See `:help v_an`, `:help v_in`, `:help v_[n`, `:help v_]n`, `:help v_[N` and `:help v_]N`.

## Surrounds

Use mini.surround to add (`sa`), replace (`sr`) or delete (`sd`) the delimiters
around existing text. Place the cursor on `name` for these examples.

| Action | Shortcut | Before | After |
| --- | --- | --- | --- |
| Quote the current word | `saiw"` | `name` | `"name"` |
| Switch to single quotes | `sr"'` | `"name"` | `'name'` |
| Remove the quotes | `sd'` | `'name'` | `name` |
| Wrap the word in a function call | `saiwf`, then type `print` and press `Enter` | `name` | `print(name)` |
| Remove the call and keep its argument | `sdf` | `print(name)` | `name` |

In `saiw"`, `iw` selects the word under the cursor. In Visual mode, the
selection takes its place. For example, select `a + b` in `a + b * c` and
press `sa)` to get `(a + b) * c`.

Use an opening delimiter to add spaces inside the pair (`sa(` gives `( a + b )`)
or a closing delimiter to omit them (`sa)` gives `(a + b)`).

## LSP and diagnostics

### Navigating and editing code

| Action | Shortcut | `vim.lsp` function |
| --- | --- | --- |
| Go to the definition | `grd` (custom) | `buf.definition()` |
| Go to the declaration | `grD` (custom) | `buf.declaration()` |
| Find implementations | `gri` | `buf.implementation()` |
| Go to the type definition | `grt` | `buf.type_definition()` |
| List references | `grr` | `buf.references()` |
| List document symbols | `gO` | `buf.document_symbol()` |
| Rename the symbol | `grn` | `buf.rename()` |
| Show code actions (Normal or Visual mode) | `gra` | `buf.code_action()` |
| Run a CodeLens action | `grx` | `codelens.run()` |
| Show signature help (Insert mode) | `Ctrl+s` | `buf.signature_help()` |

See `:help lsp` for the full documentation.

### Viewing diagnostics

| Action | Shortcut |
| --- | --- |
| Go to the previous or next diagnostic | `[d` / `]d` |
| Go to the first or last diagnostic | `[D` / `]D` |
| Show diagnostics in a floating window | `Ctrl+w d` |
| Copy diagnostics for the current line to the clipboard | `<leader>yd` (custom) |

## Debugging

[Install the debugger for your language](README.md#debugging), then open a source file.
Press `<leader>db` on an executable line, press `<leader>dc` and choose a launch configuration if prompted.
The debugger panel opens below the editor with **Scopes** selected. When execution pauses, `▶` marks the current line and variable values appear inline.

| Action | Shortcut |
| --- | --- |
| Toggle a breakpoint (`●`) on the current line | `<leader>db` (custom) |
| Start debugging or continue to the next breakpoint | `<leader>dc` (custom) |
| Step over the current line | `<leader>dn` (custom) |
| Step into a function | `<leader>di` (custom) |
| Step out of the current function | `<leader>do` (custom) |
| Inspect the value under the cursor | `<leader>dh` (custom) |
| Toggle the debugger panel | `<leader>dv` (custom) |
| Toggle the debugger REPL | `<leader>dr` (custom) |
| Terminate the session | `<leader>dt` (custom) |
| Debug the nearest Go test (requires the Go Tree-sitter parser) | `<leader>dT` (custom) |
| Debug the last Go test again | `<leader>dl` (custom) |

## Git

mini.diff compares the current buffer with the Git index. A **hunk** is a block of changed lines.
Staging updates the index. Resetting discards unstaged edits in the buffer and restores the indexed version.

| Action | Command |
| --- | --- |
| Toggle the diff overlay in the current buffer | `<leader>gd` (custom) |
| Browse unstaged hunks across the repository | `<leader>gh` (custom) |
| Jump to the previous or next hunk in the buffer | `[h` / `]h` |
| Jump to the first or last hunk in the buffer | `[H` / `]H` |
| Stage or reset the hunk under the cursor | `ghgh` / `gHgh` |
| Stage or reset the current line | `gh_` / `gH_` |
| Stage or reset a selection in Visual mode | `gh` / `gH` |

Use `gh` as a text object after an operator. For example, `ygh` copies the current hunk.

## Configuration

### Startup file and runtime paths

| Action | Command |
| --- | --- |
| Show the path to the startup file | `:echo $MYVIMRC` |
| Reload the startup file | `:source $MYVIMRC` |
| Restart Neovim and restore the session | `:restart` |
| Show the runtime paths | `:set runtimepath?` |
| Show the runtime paths as a Lua list | `:lua vim.print(vim.opt.rtp:get())` |

### Plugins and Tree-sitter parsers

Replace `{name}` with the plugin name and `{language}` with the desired language.

| Action | Command |
| --- | --- |
| List plugins managed by `vim.pack` | `:lua vim.print(vim.pack.get())` |
| Load an installed optional plugin | `:packadd {name}` |
| Update plugins | `:packupdate` |
| Remove an inactive plugin | `:packdel {name}` |
| Install a Tree-sitter parser | `:TSInstall {language}` |
| Update parsers | `:TSUpdate` |

## Troubleshooting

### Checking Neovim’s health

| What to check | Command |
| --- | --- |
| General health | `:checkhealth` |
| Message history | `:messages` |
| Loaded scripts | `:scriptnames` |
| LSP clients and configuration | `:checkhealth vim.lsp` |
| Debug adapters | `:checkhealth dap` |
| Conform formatters | `:ConformInfo` |
| Neovim’s Tree-sitter integration | `:checkhealth vim.treesitter` |
| nvim-treesitter plugin | `:checkhealth nvim-treesitter` |

### Tracing unexpected behavior

| Question | Command |
| --- | --- |
| Where was the `number` option set? | `:verbose set number?` |
| Where was `gd` mapped in Normal mode? | `:verbose nmap gd` |
| Which commands run before a file is written? | `:verbose autocmd BufWritePre` |
| Which highlight groups apply under the cursor? | `:Inspect` |
| How does Tree-sitter parse the document? | `:InspectTree` |
