-- bootstrap lazy.nvim, LazyVim and your plugins

-- Set leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Load core configuration
require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.commands")
require("config.lsp")

-- Initialize plugin manager
require("config.lazy")
