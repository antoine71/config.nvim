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
})

-- Gruvbox Material configuration

vim.g.gruvbox_material_background = "hard"
vim.g.gruvbox_material_foreground = "material"

vim.cmd.colorscheme("gruvbox-material")
