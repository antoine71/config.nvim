-- Windows commands
vim.keymap.set("n", "<leader>q", vim.cmd.quit, {
  desc = "Close current window",
})
vim.keymap.set("n", "<leader>o", vim.cmd.only, {
  desc = "Close other windows",
})

-- Buffers commands
vim.keymap.set("n", "<leader>n", vim.cmd.enew, {
  desc = "Edit a new buffer in current window",
})
vim.keymap.set("n", "<leader>s", vim.cmd.new, {
  desc = "Open new window horizontally with empty buffer",
})
vim.keymap.set("n", "<leader>v", vim.cmd.vnew, {
  desc = "Open new window vertically with empty buffer",
})

-- Yank diagnostic
vim.keymap.set("n", "<leader>yd", function()
  local diagnostics = vim.diagnostic.get(0, {
    lnum = vim.fn.line(".") - 1,
  })

  local messages = vim.tbl_map(function(d)
    return d.message
  end, diagnostics)

  if #messages > 0 then
    vim.fn.setreg("+", table.concat(messages, "\n"))
    vim.notify("Diagnostics copied")
  end
end, { desc = "Yank diagnostics" })
