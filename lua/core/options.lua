local opt = vim.opt
local g = vim.g

opt.ambiwidth = 'single'
opt.autoindent = true
opt.encoding = 'utf-8'
opt.expandtab = true
opt.guifont = 'Hack Nerd Font Mono'
opt.list = true
opt.listchars = {
    tab = '>-',
    trail = '_'
}
opt.number = true
opt.relativenumber = true
opt.shiftwidth = 4
opt.smartindent = true
opt.softtabstop = 4
opt.tabstop = 4
opt.termguicolors = true

g.loaded_node_provider = 0
g.loaded_perl_provider = 0
g.loaded_python3_provider = 0
g.loaded_ruby_provider = 0
