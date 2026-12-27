-- LSP Keymaps
local group = vim.api.nvim_create_augroup("UserLsp", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
  group = group,
  desc = "Configure LSP buffer",
  callback = function(event)
    vim.keymap.set("n", "grd", vim.lsp.buf.definition, {
      buffer = event.buf,
      desc = "Go to definition",
    })

    vim.keymap.set("n", "grD", vim.lsp.buf.declaration, {
      buffer = event.buf,
      desc = "Go to declaration",
    })

    vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, {
      buffer = event.buf,
      desc = "Show diagnostic",
    })
  end,
})

-- Enable language servers
vim.lsp.enable({
  "gopls",
  "basedpyright",
  "ruff",
  "lua_ls",
  "clangd",
  "ts_ls",
  "html",
  "cssls",
  "jsonls",
  "yamlls",
  "tombi",
  "bashls",
  "marksman",
})

vim.lsp.config("ruff", {
    init_options = {
        settings = {
            lint = {
                select = { "E", "W" },
            },
        },
    },
})
