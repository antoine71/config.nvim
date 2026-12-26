vim.opt.completeopt = {
  "menu",
  "menuone",
  "noselect",
  "popup",
}

local group = vim.api.nvim_create_augroup(
  "UserCompletion",
  { clear = true }
)

vim.api.nvim_create_autocmd("LspAttach", {
  group = group,
  desc = "Enable LSP completion",
  callback = function(event)
    local client = vim.lsp.get_client_by_id(
      event.data.client_id
    )

    if not client then
      return
    end

    if client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(
        true,
        client.id,
        event.buf,
        { autotrigger = true }
      )

      vim.keymap.set('i', '<C-Space>', function()
        vim.lsp.completion.get()
      end, {
        buffer = event.buf,
        desc = "Trigger LSP Completion",
      })
    end
  end,
})
