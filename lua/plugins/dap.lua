local dap = require("dap")

-- Keymaps
vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "Start / Continue" })
vim.keymap.set("n", "<leader>dn", dap.step_over, { desc = "Step over" })
vim.keymap.set("n", "<leader>di", dap.step_into, { desc = "Step into" })
vim.keymap.set("n", "<leader>do", dap.step_out, { desc = "Step out" })
vim.keymap.set("n", "<leader>dt", dap.terminate, { desc = "Terminate" })
vim.keymap.set("n", "<leader>dr", dap.repl.toggle, { desc = "Toggle REPL" })
vim.keymap.set("n", "<leader>dh", function()
  require("dap.ui.widgets").hover()
end, { desc = "Inspect value" })

-- Debugger signs
vim.fn.sign_define("DapBreakpoint", {
  text = "●",
  texthl = "Red",
})

vim.fn.sign_define("DapBreakpointCondition", {
  text = "◆",
  texthl = "Orange",
})

vim.fn.sign_define("DapBreakpointRejected", {
  text = "○",
  texthl = "Red",
})

vim.fn.sign_define("DapLogPoint", {
  text = "◆",
  texthl = "Blue",
})

vim.fn.sign_define("DapStopped", {
  text = "▶",
  texthl = "Green",
  linehl = "Visual",
})

-- Virtual text
require("nvim-dap-virtual-text").setup()


-- Debugger UI
require("dap-view").setup({
  auto_toggle = true,

  winbar = {
    default_section = "scopes",
    sections = {
      "scopes",
      "watches",
      "breakpoints",
      "threads",
      "repl",
      "console",
      "exceptions",
    },
  },

  windows = {
    size = 0.30,
    position = "below",
  },
})

vim.keymap.set("n", "<leader>dv", "<cmd>DapViewToggle<cr>", {
  desc = "Toggle debugger UI",
})

-- Python
require("dap-python").setup("uv")

-- Go
require("dap-go").setup()

vim.keymap.set("n", "<leader>dT", function()
  require("dap-go").debug_test()
end, { desc = "Debug Go test" })

vim.keymap.set("n", "<leader>dl", function()
  require("dap-go").debug_last_test()
end, { desc = "Debug last Go test" })

-- C / C++
require("dap-lldb").setup()
