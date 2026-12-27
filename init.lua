vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.keymaps")
require("config.autocmds")

require("config.ui")
require("config.plugins")

require("config.treesitter")
require("config.completion")
require("config.lsp")
require("config.picker")
require("config.formatting")
require("config.statusline")
require("config.diff")
require("config.git")
require("config.icons")
require("config.pairs")
require("config.surround")
