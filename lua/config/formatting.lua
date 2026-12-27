local conform = require("conform")

conform.setup({
  formatters_by_ft = {
    lua = { "stylua" },
    python = {
      "ruff_organize_imports",
      "ruff_format",
    },
    go = { "gofmt" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    objc = { "clang-format" },
    objcpp = { "clang-format" },
    cuda = { "clang-format" },
    toml = { "tombi" },
    sh = { "shfmt" },
    bash = { "shfmt" },
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    html = { "prettier" },
    css = { "prettier" },
    scss = { "prettier" },
    less = { "prettier" },
    json = { "prettier" },
    jsonc = { "prettier" },
    yaml = { "prettier" },
    ["yaml.docker-compose"] = { "prettier" },
    ["yaml.gitlab"] = { "prettier" },
    markdown = { "prettier" },
    ["markdown.mdx"] = { "prettier" },
  },

  default_format_opts = {
    lsp_format = "fallback",
  },

  format_on_save = {
    timeout_ms = 500,
    lsp_format = "fallback",
  },
})

-- Format buffer keymap
vim.keymap.set("n", "<leader>F", function()
  conform.format({
    async = true,
    lsp_format = "fallback",
  }, function(err)
    if not err then
      vim.notify("Buffer formatted", vim.log.levels.INFO)
    end
  end)
end, { desc = "Format buffer" })
