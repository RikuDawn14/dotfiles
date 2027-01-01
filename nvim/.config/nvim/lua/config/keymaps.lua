-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local keymap = vim.keymap

-- Search
keymap.set("n", "<leader>h", "<cmd>nohlsearch<cr>", {
  desc = "Clear search highlighting",
})

-- Toggle spell checking
vim.keymap.set("n", "<leader>us", function()
  vim.opt.spell = not vim.opt.spell
end, { desc = "Toggle Spell Check" })

-- Whitespace
keymap.set("n", "<leader>l", function()
  vim.opt.list = not vim.opt.list:get()
end, {
  desc = "Toggle whitespace visibility",
})

-- Window navigation
keymap.set("n", "<C-h>", "<C-w>h", {
  desc = "Move to left window",
})
keymap.set("n", "<C-j>", "<C-w>j", {
  desc = "Move to lower window",
})
keymap.set("n", "<C-k>", "<C-w>k", {
  desc = "Move to upper window",
})
keymap.set("n", "<C-l>", "<C-w>l", {
  desc = "Move to right window",
})

-- File management
keymap.set("n", "<leader>w", "<cmd>write<cr>", {
  desc = "Save file",
})
keymap.set("n", "<leader>q", "<cmd>quit<cr>", {
  desc = "Quit Neovim",
})
keymap.set("n", "<C-s>", "<cmd>write<cr>", {
  desc = "Save file",
})

-- Open LazyGit.
vim.keymap.set("n", "<leader>gg", function()
  Snacks.lazygit()
end, { desc = "LazyGit" })
