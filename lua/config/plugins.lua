vim.pack.add({
  "https://github.com/sainnhe/gruvbox-material",
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    version = "main"
  },
  "https://github.com/nvim-mini/mini.pick",
  "https://github.com/stevearc/conform.nvim",
})

-- Gruvbox Material configuration
vim.opt.termguicolors = true
vim.opt.background = "dark"

vim.g.gruvbox_material_background = "hard"
vim.g.gruvbox_material_foreground = "material"

vim.cmd.colorscheme("gruvbox-material")
