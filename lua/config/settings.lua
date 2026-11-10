-- Leader must be set before plugins are loaded
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- UI
vim.opt.number = true
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.splitkeep = "screen"
vim.opt.wrap = false
vim.opt.mouse = "a"
vim.opt.confirm = true

-- Editing
vim.opt.clipboard = "unnamedplus"
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.smarttab = true
vim.opt.smartindent = true
vim.opt.expandtab = true
vim.opt.undofile = true
vim.opt.undolevels = 10000

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true

-- Responsiveness (default 4000 makes diagnostics/hover feel slow)
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400

-- Disable unused providers to speed up startup
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0

local severity = vim.diagnostic.severity

vim.diagnostic.config({
    virtual_text = true,
    severity_sort = true,
    update_in_insert = false,
    float = {
        border = "rounded",
        source = true,
    },
    signs = {
        text = {
            [severity.ERROR] = " ",
            [severity.WARN] = " ",
            [severity.HINT] = " ",
            [severity.INFO] = " ",
        },
    },
})
