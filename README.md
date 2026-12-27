# Neovim Configuration

A minimalist configuration for **Neovim 0.12+ on Arch Linux**. It uses Neovim’s built-in features wherever possible, including LSP, completion and diagnostics. Neovim’s native package manager, `vim.pack`, manages just four plugins: Gruvbox Material, mini.pick, conform.nvim and nvim-treesitter.

## Features

- **Global statusline** shows the current mode, file path, modified flag, error and warning counts, file type, cursor position and progress through the file.
- **Whitespace markers** highlight tabs (`»`), trailing spaces (`·`) and non-breaking spaces (`␣`).
- **Autosave** writes modified files after Normal-mode edits, when leaving Insert mode or switching buffers, and when Neovim loses focus.
- **Formatting** runs on `:w` (500 ms timeout) or with `<Space>F`. Autosave skips formatting. Conform falls back to LSP when no formatter is available.
- **Native LSP completion** triggers automatically on server-defined characters or manually with `<C-Space>`.
- **Linting** uses Neovim’s built-in LSP client. Inline diagnostics show their source when multiple tools report issues in the same buffer.
- **Search** with mini.pick covers files (`<Space>ff`), live grep (`<Space>fg`), buffers (`<Space>fb`) and help (`<Space>fh`).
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

For diagnostic icons in the sign column, select a Nerd Font in your terminal settings.

Accept the `vim.pack` prompt on first launch, then install the Tree-sitter parsers for highlighting and folding.

```vim
:TSInstall bash c cpp css cuda diff go gomod gosum gowork html javascript jsdoc json lua luadoc luap markdown markdown_inline objc python query regex scss toml tsx typescript vim vimdoc yaml
```

Run `:TSUpdate` after updating nvim-treesitter.

## Language tools

Install only the language servers and formatters you need.

```sh
sudo pacman -S --needed lua-language-server stylua pyright ruff go gopls clang \
  bash-language-server shellcheck shfmt typescript typescript-language-server prettier \
  vscode-html-languageserver vscode-css-languageserver vscode-json-languageserver \
  yaml-language-server tombi marksman
```

| File types | Language servers and linting | Formatter |
| --- | --- | --- |
| Lua | lua-language-server | stylua |
| Python | pyright-langserver (type checking), `ruff server` (linting) | ruff (sort imports, then format) |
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

## Troubleshooting

- LSP — `:checkhealth vim.lsp`
- Formatting — `:ConformInfo`
- Tree-sitter — `:checkhealth nvim-treesitter`
