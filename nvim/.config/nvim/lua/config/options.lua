-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

-- UI
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.showcmd = true
opt.showmode = true
opt.ruler = true
opt.signcolumn = "yes"
opt.termguicolors = true

-- Command line
opt.wildmenu = true
opt.wildmode = "longest:full,full"

-- Search
opt.incsearch = true
opt.hlsearch = true
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "nosplit"

-- Indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true
opt.shiftround = true

-- File handling
opt.backup = false
opt.writebackup = false
opt.updatetime = 300
opt.autoread = true
opt.undofile = true
opt.undolevels = 10000

-- Clipboard
opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus"

-- Splits
opt.splitbelow = true
opt.splitright = true

-- Spell checking
vim.opt.spell = false
vim.opt.spelllang = "en_us"

-- Completion
opt.completeopt = "menu,menuone,noselect"
opt.pumheight = 10

-- Whitespace visibility
opt.list = true
opt.listchars = {
  tab = ">-",
  trail = "·",
  nbsp = "␣",
  extends = "…",
  precedes = "…",
}

-- General
opt.mouse = "a"
opt.confirm = true
opt.timeoutlen = 300

-- Markdown
vim.g.markdown_recommended_style = 0
