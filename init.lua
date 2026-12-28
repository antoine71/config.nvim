vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.keymaps")
require("config.autocmds")

require("config.ui")
require("config.plugins")

require("config.mini")
require("config.treesitter")
require("config.completion")
require("config.lsp")
require("config.picker")
require("config.formatting")
require("config.git")
require("config.clue")
require("config.bufremove")
require("config.files")

require("plugins.dap")
