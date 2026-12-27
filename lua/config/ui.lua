-- Colors
vim.opt.termguicolors = true
vim.opt.background = "dark"

-- Windows
vim.opt.winborder = "rounded"
vim.opt.laststatus = 3
vim.opt.showtabline = 1

-- Command bar
vim.opt.showmode = false

-- Gutter
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.foldcolumn = "0"

-- Invisible characters
vim.opt.list = true

vim.opt.listchars = {
  tab = "» ",
  trail = "·",
  nbsp = "␣",
}

vim.opt.fillchars = {
  eob = " ",
  vert = "│",
  fold = " ",
}

-- Diagnostics
vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "",
      [vim.diagnostic.severity.WARN] = "",
      [vim.diagnostic.severity.INFO] = "",
      [vim.diagnostic.severity.HINT] = "󰌵",
    },
  },
  virtual_text = {
    prefix = "●",
    spacing = 4,
    source = "if_many",
  },
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = "rounded",
    source = true,
  },
})

-- Highlight overrides
local group = vim.api.nvim_create_augroup("UserHighlights", { clear = true })

vim.api.nvim_create_autocmd("ColorScheme", {
  group = group,
  callback = function()
    vim.api.nvim_set_hl(0, "FloatBorder", {
      fg = "#928374",
    })
    vim.api.nvim_set_hl(0, "MiniDiffSignAdd", { link = "Green" })
    vim.api.nvim_set_hl(0, "MiniDiffSignChange", { link = "Orange" })
    vim.api.nvim_set_hl(0, "MiniDiffSignDelete", { link = "Red" })
  end,
})
