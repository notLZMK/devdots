vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true
vim.g.clipboard = "osc52"
vim.o.number = true
vim.o.relativenumber = true
vim.opt.termguicolors = true

-- Disable swap files
vim.o.swapfile = false
vim.o.backup = false
vim.o.writebackup = false

-- don't show the mode
vim.o.showmode = false

-- configure tab to insert spaces
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 0

-- Undo changes after exiting and reopening the file:
vim.opt.undofile = true

-- how neovim display certain whitespace characters
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- show which line cursor is on
vim.o.cursorline = true

-- Splits
vim.o.splitbelow = true
vim.o.splitright = true

-- Scroll
vim.o.scrolloff = 8
vim.o.sidescrolloff = 8

