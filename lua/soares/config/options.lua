local opt = vim.opt

-- UI
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = 'yes'
opt.termguicolors = true
opt.wrap = false
opt.scrolloff = 8
opt.laststatus = 3
opt.showmode = false
opt.winborder = 'rounded'

-- Indentação (prettier usa 2 espaços por padrão)
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

-- Busca
opt.ignorecase = true
opt.smartcase = true

-- Splits
opt.splitright = true
opt.splitbelow = true

-- Comportamento
opt.clipboard = 'unnamedplus'
opt.mouse = 'a'
opt.undofile = true
opt.swapfile = false
opt.updatetime = 250
opt.timeoutlen = 400
opt.confirm = true
