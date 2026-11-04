vim.g.mapleader = ","
vim.g.undodir = vim.fn.stdpath('cache')..'/undodir'
vim.g.python3_host_prog = '/usr/bin/python3'
vim.g.tex_flavor = 'latex'

require("config.autocmds")
require("config.options")
require("plugins")

vim.cmd [[colorscheme base16-cactus]]

require("config.keymaps")
