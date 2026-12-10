local opt = vim.opt_local

opt.textwidth = 100
opt.wrap = true
opt.linebreak = true
opt.breakindent = true

-- Auto hard-wrap while typing prose, respecting textwidth
opt.formatoptions:append("t")
