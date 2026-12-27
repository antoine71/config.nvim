local M = {}

local modes = {
  n = "NORMAL",
  i = "INSERT",
  v = "VISUAL",
  V = "V-LINE",
  ["\22"] = "V-BLOCK",
  c = "COMMAND",
  R = "REPLACE",
  t = "TERMINAL",
  s = "SELECT",
}

local function get_mode()
  local mode = vim.api.nvim_get_mode().mode
  return modes[mode] or modes[mode:sub(1, 1)] or mode
end

local function get_diagnostics(bufnr)
  local counts = vim.diagnostic.count(bufnr)

  local errors = counts[vim.diagnostic.severity.ERROR] or 0

  local warnings = counts[vim.diagnostic.severity.WARN] or 0

  local result = {}

  if errors > 0 then
    table.insert(result, "%#DiagnosticError#E:" .. errors .. "%*")
  end

  if warnings > 0 then
    table.insert(result, "%#DiagnosticWarn#W:" .. warnings .. "%*")
  end

  return table.concat(result, " ")
end

function M.render()
  local winid = vim.g.statusline_winid
  local bufnr = vim.api.nvim_win_get_buf(winid)

  return table.concat({
    " ",
    get_mode(),
    " | ",
    "%<%f %m",
    " ",
    get_diagnostics(bufnr),
    "%=",
    "%y",
    " | ",
    "%l:%c",
    " | ",
    "%p%% ",
  })
end

vim.opt.statusline = "%!v:lua.require('config.statusline').render()"

return M
