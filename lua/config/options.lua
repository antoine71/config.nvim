-- Display
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.wrap = false

-- Indentation
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- Clipboard
vim.opt.clipboard = "unnamedplus"

-- Persistence
vim.opt.swapfile = false
vim.opt.undofile = true

-- Windows management
vim.opt.splitright = true
vim.opt.splitbelow = true

-- File search
vim.opt.path:append("**")

-- Command-line completion
vim.opt.wildmenu = true
vim.opt.wildmode = { "longest:full", "full" }
vim.opt.wildoptions = { "pum", "fuzzy" }
vim.opt.wildignore:append(
    "*/.git/*,*/node_modules/*,*/__pycache__/*,*.o,*.pyc"
)

-- External grep
if vim.fn.executable("rg") == 1 then
    vim.opt.grepprg = "rg --vimgrep --smart-case"
    vim.opt.grepformat = "%f:%l:%c:%m"
end
