local group = vim.api.nvim_create_augroup(
  "UserTreesitter",
  { clear = true }
)

vim.api.nvim_create_autocmd("FileType", {
    group = group,
    callback = function(args)
        local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)

        if lang and vim.treesitter.language.add(lang) then
            vim.opt_local.foldmethod = "expr"
            vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
            vim.opt_local.foldlevel = 99
            vim.treesitter.start(args.buf, lang)
        end
    end,
})
