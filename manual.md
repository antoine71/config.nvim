# Neovim cheat sheet

[Buffers and windows](#buffers-and-windows) · [Navigation](#navigation) · [Editing](#editing) · [LSP and diagnostics](#lsp-and-diagnostics) · [Git](#git) · [Configuration](#configuration) · [Troubleshooting](#troubleshooting)

Shortcuts work in **Normal mode** unless otherwise noted.
For `Ctrl+w s`, press `Ctrl+w`, release both keys, then press `s`.
In this configuration, **`<leader>` is the spacebar**.

## Buffers and windows

A **buffer** holds text in memory. A **window** displays a buffer.
A **tab page** groups one or more windows.

### Switching buffers

| Action | Command |
| --- | --- |
| List buffers and their numbers | `:ls` or `:buffers` |
| Show buffer N | `:buffer N` |
| Switch to the previous or next buffer | `[b` / `]b` |
| Switch to the first or last buffer | `[B` / `]B` |
| Create an empty buffer in the current window | `<leader>n` (custom) |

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
| Open the file explorer | `<leader>e` (custom) |
| Find files | `<leader>ff` (custom) |
| Search file contents as you type | `<leader>fg` (custom) |
| Search for the word under the cursor | `<leader>fw` (custom) |
| Find an open buffer | `<leader>fb` (custom) |
| Search help tags | `<leader>fh` (custom) |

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

### Spelling

For spelling suggestions, press `z=` in Normal mode
or `Ctrl+x Ctrl+s` in Insert mode.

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
| Show diagnostics in a floating window | `Ctrl+w d` or `<leader>d` (custom) |
| Copy diagnostics for the current line to the clipboard | `<leader>yd` (custom) |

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
