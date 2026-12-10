local opt = vim.opt

opt.termguicolors = true

opt.colorcolumn = "100"
opt.signcolumn = "yes"
opt.hlsearch = false
opt.ignorecase = true
opt.smartcase = true
opt.errorbells = false
opt.wrap = false
opt.cursorline = true

opt.laststatus = 2
opt.showmode = false

opt.relativenumber = true
opt.number = true
opt.scrolloff = 8
opt.smoothscroll = true

opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.smartindent = true

opt.mouse = "a"

opt.undofile = true
opt.undolevels = 10000

opt.foldenable = false
opt.foldlevel = 999
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"

opt.updatetime = 50
opt.autoread = true
