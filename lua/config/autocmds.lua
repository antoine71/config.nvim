local group = vim.api.nvim_create_augroup(
    "UserConfig",
    { clear = true }
)

-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
    group = group,
    desc = "Highlight yanked text",
    callback = function()
        vim.hl.hl_op({ timeout = 200 })
    end,
})

-- Enable spell checking and wrapping for prose
vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = { "markdown", "text" },
    desc = "Configure prose editing",
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        vim.opt_local.spell = true
        vim.opt_local.spelllang = { "fr", "en" }
    end,
})

-- Autosave
vim.api.nvim_create_autocmd({
    "InsertLeave",
    "TextChanged",
    "BufLeave",
    "FocusLost",
}, {
    group = group,
    desc = "Automatically save modified buffers",
    nested = false, -- Skip BufWritePre formatting during autosave.
    callback = function(event)
        local buf = event.buf

        if vim.bo[buf].buftype == ""
            and vim.bo[buf].modifiable
            and not vim.bo[buf].readonly
            and vim.bo[buf].modified
            and vim.api.nvim_buf_get_name(buf) ~= ""
        then
            vim.api.nvim_buf_call(buf, function()
                vim.cmd.update({ mods = { silent = true } })
            end)
        end
    end,
})
