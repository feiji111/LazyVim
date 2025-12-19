-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local map = vim.keymap.set

map("n", "<C-g>", "ggVG", { desc = "Select all" })
map("n", "<C-z>", "u", { desc = "Undo" })
map("i", "<C-z>", "<C-o>u", { desc = "Undo" })
map("n", "<C-l>", "V", { noremap = true, silent = true, desc = "Select Line" })
map("i", "<C-l>", "<Esc>V", { noremap = true, desc = "Select Line" })

map({ "n", "v" }, "<C-a>", "0", { noremap = true, silent = true, desc = "Go to line begin" })
map({ "n", "v" }, "<C-e>", "$", { noremap = true, silent = true, desc = "Go to line end" })
map("i", "<C-a>", "<C-o>0", { noremap = true, silent = true })
map("i", "<C-e>", "<C-o>$", { noremap = true, silent = true })

local bufopts = { noremap = true, silent = true, buffer = bufnr }

map("n", "<space>r", vim.diagnostic.open_float, bufopts)
