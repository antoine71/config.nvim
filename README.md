# Neovim Configuration

A minimalist configuration for **Neovim 0.12+ on Arch Linux**. It uses Neovim’s built-in features wherever possible, including LSP, completion and diagnostics. Neovim’s native package manager, `vim.pack`, manages Gruvbox Material, conform.nvim, nvim-dap and its extensions, nvim-treesitter and twelve mini.nvim modules.

## Features

- **Global statusline** uses mini.statusline to show the current mode, Git branch, change counts, diagnostics, file information and cursor position as space allows.
- **Git integration** marks changed lines in the sign column. Toggle the diff overlay with `<Space>gd` or browse unstaged changes across the repository with `<Space>gh`. See the [Git shortcuts](manual.md#git) to stage or reset changes.
- **Whitespace markers** highlight tabs (`»`), trailing spaces (`·`) and non-breaking spaces (`␣`).
- **Autosave** writes modified files after Normal-mode edits, when leaving Insert mode or switching buffers, and when Neovim loses focus.
- **Formatting** runs on `:w` (500 ms timeout) or with `<Space>F`. Autosave skips formatting. Conform falls back to LSP when no formatter is available.
- **Automatic pairs** with mini.pairs close brackets and quotes as you type. Use mini.surround to [add, replace or remove surrounds](manual.md#surrounds) around existing text.
- **Argument lists** can be split across lines or joined on one line with `gS` (mini.splitjoin).
- **Native LSP completion** triggers automatically on server-defined characters or manually with `<C-Space>`.
- **Linting** uses Neovim’s built-in LSP client. Inline diagnostics show their source when multiple tools report issues in the same buffer.
- **Debugging** with nvim-dap shows variable values inline and opens a debugger panel below the editor. Set a breakpoint with `<Space>db` and start with `<Space>dc`. See the [debugging shortcuts](manual.md#debugging).
- **Search** with mini.pick covers files (`<Space>ff`), live grep (`<Space>fg`), the word under the cursor (`<Space>fw`), buffers (`<Space>fb`) and help (`<Space>fh`).
- **File explorer** opens mini.files at the current file (`<Space>e`) or in the working directory (`<Space>E`).
- **Buffer management** with mini.bufremove lets you delete the current buffer with `<Space>bd` while keeping the window layout.
- **Shortcut hints** appear after a 500 ms pause. Press `<Space>` to see available leader shortcuts with mini.clue.
- **Tree-sitter** provides syntax highlighting and code folding.
- **Persistent undo** keeps edit history across sessions.
- **Prose editing** enables soft wrapping and French and English spell checking for Markdown and plain text.
- **System clipboard** is the default for yanks and pastes. Use `<Space>yd` to copy the current line’s diagnostics.

## Installation

```sh
sudo pacman -Syu --needed neovim git ripgrep tree-sitter-cli gcc curl tar
sudo pacman -S --needed wl-clipboard  # X11: use xclip instead

git clone https://github.com/antoine71/config.nvim.git ~/.config/nvim
nvim
```

For diagnostic and file icons, select a Nerd Font in your terminal settings.

Accept the `vim.pack` prompt on first launch, then install the Tree-sitter parsers for highlighting and folding.

```vim
:TSInstall bash c cpp css cuda diff go gomod gosum gowork html javascript jsdoc json lua luadoc luap markdown markdown_inline objc python query regex scss toml tsx typescript vim vimdoc yaml
```

Run `:TSUpdate` after updating nvim-treesitter.

## Language tools

Install only the language servers and formatters you need.

```sh
sudo pacman -S --needed lua-language-server stylua uv ruff go gopls clang \
  bash-language-server shellcheck shfmt typescript typescript-language-server prettier \
  vscode-html-languageserver vscode-css-languageserver vscode-json-languageserver \
  yaml-language-server tombi marksman
uv tool install basedpyright
```

| File types | Language servers and linting | Formatter |
| --- | --- | --- |
| Lua | lua-language-server | stylua |
| Python | basedpyright-langserver (type checking), `ruff server` (linting) | ruff (sort imports, then format) |
| Go, go.mod, go.work | gopls with Staticcheck | gofmt (Go source only) |
| C, C++, Objective-C, Objective-C++, CUDA | clangd with clang-tidy | clang-format |
| sh, Bash | bash-language-server with ShellCheck | shfmt |
| JavaScript, JSX, TypeScript, TSX | typescript-language-server | prettier |
| HTML | vscode-html-language-server | prettier |
| CSS, SCSS, Less | vscode-css-language-server | prettier |
| JSON, JSONC | vscode-json-language-server | prettier |
| YAML | yaml-language-server | prettier |
| TOML | tombi | tombi |
| Markdown, MDX | marksman | prettier |

## Debugging

Install the tools for the languages you want to debug. The debugger plugins use executables on your `PATH`.

| Language | Plugin | Arch Linux installation |
| --- | --- | --- |
| Python | nvim-dap-python runs debugpy through uv | `sudo pacman -S --needed uv` |
| Go | nvim-dap-go uses Delve (`dlv`) | `sudo pacman -S --needed go delve` |
| C, C++, Rust | nvim-dap-lldb uses CodeLLDB | `yay -S codelldb-bin` (AUR) |

For C and C++, build with debug symbols before launching. For example, run `gcc -g -O0 main.c -o main` and select `./main` when prompted.

## Troubleshooting

- Debugging — `:checkhealth dap`
- LSP — `:checkhealth vim.lsp`
- Formatting — `:ConformInfo`
- Tree-sitter — `:checkhealth nvim-treesitter`
