-- Indent / Tabs
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.autoindent = true

-- Search
vim.opt.incsearch = true
vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- UI / Display
vim.opt.number = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true

-- Whitespace
vim.opt.list = true
vim.opt.listchars = {
  trail = "·",
  tab = "»·",
}

-- CursorHold 等の反応（diagnostics / gitsigns など）を良くする
vim.opt.updatetime = 300

-- Folding
vim.opt.foldenable = false

-- Behavior
vim.opt.backspace = { "indent", "eol", "start" }
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"

-- Swap / Backup / Undo
vim.opt.swapfile = true
vim.opt.backup = false
vim.opt.writebackup = false

vim.opt.undofile = true
local state = vim.fn.stdpath("state")
local swapdir = state .. "/swap/"
local undodir = state .. "/undo/"
vim.opt.directory = { swapdir }
vim.opt.undodir = { undodir }

vim.fn.mkdir(swapdir, "p")
vim.fn.mkdir(undodir, "p")
