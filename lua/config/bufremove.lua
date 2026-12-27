local bufremove = require("mini.bufremove")

bufremove.setup()

vim.keymap.set("n", "<leader>bd", bufremove.delete, {
  desc = "Delete buffer",
})

vim.keymap.set("n", "<leader>bD", function()
  bufremove.delete(0, true)
end, { desc = "Force delete buffer" })
