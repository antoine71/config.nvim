local files = require("mini.files")

vim.keymap.set("n", "<leader>e", function()
  files.open(vim.api.nvim_buf_get_name(0))
end, { desc = "Explore current file" })

vim.keymap.set("n", "<leader>E", function()
  files.open(vim.uv.cwd())
end, { desc = "Explore working directory" })
