-- Encoding
vim.o.encoding = "utf-8"

-- Disable unused remote plugin providers
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

-- Numbering
vim.o.number = true
vim.o.relativenumber = true
vim.o.numberwidth = 2

-- Searching/Replacing
vim.o.incsearch = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = false
vim.o.inccommand = "nosplit"

-- Undo
vim.o.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.o.undofile = true

-- Swapping and Backups
vim.o.swapfile = false
vim.o.backup = false

-- Highlight current line
vim.o.cursorline = true

-- Display
vim.o.redrawtime = 100
vim.o.guicursor = ""
vim.o.pumblend = 0
vim.o.winblend = 0
vim.o.pumheight = 10
vim.o.wrap = false
vim.o.colorcolumn = "121"
vim.o.cursorline = true
vim.o.termguicolors = true

-- Mouse/Keyboard
vim.o.mouse = "a"

-- TODO: linematch is breaking diffget for some reason
vim.opt.diffopt:remove("linematch:40")

-- Completion
vim.opt.completeopt = { "menu", "menuone", "noinsert", "noselect" }

-- Matchpairs
vim.o.matchpairs = "(:),{:},[:],<:>"

-- Splits
vim.o.splitright = true
vim.o.splitbelow = true

-- Buffers
vim.o.hidden = true

-- Default tabbing
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

-- Leader
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Netrw settings
vim.g.netrw_banner = false
vim.g.netrw_altfile = 1
