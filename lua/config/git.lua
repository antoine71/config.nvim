require("mini.git").setup()

local diff = require("mini.diff")

diff.setup({
  view = {
    style = "sign",
    signs = {
      add = "▎",
      change = "▎",
      delete = "▁",
    },
  },
})

vim.keymap.set("n", "<leader>gd", MiniDiff.toggle_overlay, {
  desc = "Toggle diff overlay",
})
