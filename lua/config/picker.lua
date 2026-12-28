local pick = require("mini.pick")

pick.setup({})

vim.keymap.set("n", "<leader>ff", pick.builtin.files, {
  desc = "Find files",
})
vim.keymap.set("n", "<leader>fg", pick.builtin.grep_live, {
  desc = "Live grep",
})
vim.keymap.set("n", "<leader>fb", pick.builtin.buffers, {
  desc = "Find buffers",
})
vim.keymap.set("n", "<leader>fh", pick.builtin.help, {
  desc = "Find help",
})
vim.keymap.set("n", "<leader>fw", function()
  pick.builtin.grep({
    pattern = vim.fn.expand("<cword>"),
  })
end, { desc = "Find current word" })
vim.keymap.set("n", "<leader>r", pick.builtin.resume, {
  desc = "Resume last picker",
})

local extra = require("mini.extra")

extra.setup({})

vim.keymap.set("n", "<leader>gh", extra.pickers.git_hunks, {
  desc = "Find git hunks",
})
vim.keymap.set("n", "<leader>fq", function()
  extra.pickers.list({ scope = "quickfix" })
end, {
  desc = "Quickfix list",
})
