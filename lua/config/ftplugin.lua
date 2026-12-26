-- Override indentation without replacing the built-in filetype plugins.
return function(width, use_tabs)
  vim.bo.expandtab = not use_tabs
  vim.bo.tabstop = width
  vim.bo.shiftwidth = width
  vim.bo.softtabstop = use_tabs and 0 or width

  local undo = "setlocal expandtab< tabstop< shiftwidth< softtabstop<"
  local previous = vim.b.undo_ftplugin
  vim.b.undo_ftplugin = previous and (previous .. " | " .. undo) or undo
end
