vim.pack.add({
  "https://github.com/sainnhe/gruvbox-material",
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    version = "main",
  },
  "https://github.com/nvim-mini/mini.pick",
  "https://github.com/nvim-mini/mini.extra",
  "https://github.com/nvim-mini/mini.diff",
  "https://github.com/nvim-mini/mini.icons",
  "https://github.com/nvim-mini/mini-git",
  "https://github.com/nvim-mini/mini.statusline",
  "https://github.com/nvim-mini/mini.surround",
  "https://github.com/nvim-mini/mini.pairs",
  "https://github.com/nvim-mini/mini.clue",
  "https://github.com/nvim-mini/mini.bufremove",
  "https://github.com/nvim-mini/mini.files",
  "https://github.com/nvim-mini/mini.splitjoin",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/mfussenegger/nvim-dap",
  "https://github.com/mfussenegger/nvim-dap-python",
  "https://github.com/leoluz/nvim-dap-go",
  "https://github.com/julianolf/nvim-dap-lldb",
  {
    src = "https://github.com/igorlfs/nvim-dap-view",
    version = vim.version.range("1.*"),
  },
  "https://github.com/theHamsta/nvim-dap-virtual-text",
})

-- Gruvbox Material configuration

vim.g.gruvbox_material_background = "hard"
vim.g.gruvbox_material_foreground = "material"

vim.cmd.colorscheme("gruvbox-material")
