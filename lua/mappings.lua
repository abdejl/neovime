require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
local map = vim.keymap.set

-- 1. Use Ctrl+t to Open/Close Terminal while in Normal Mode
map("n", "<C-t>", function()
  require("nvchad.term").toggle { pos = "sp", id = "htoggle", size = 0.7 }
end, { desc = "Toggle Terminal Horizontal" })

-- 2. Use Ctrl+t to Open/Close Terminal while INSIDE the Terminal
map("t", "<C-t>", function()
  require("nvchad.term").toggle { pos = "sp", id = "htoggle", size = 0.5 }
end, { desc = "Toggle Terminal Horizontal" })

local map = vim.keymap.set

-- 1. Ctrl + e: Toggle File Explorer (Open/Close)
map("n", "<C-e>", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle Explorer" })

-- 2. Ctrl + f: Find Files (Search)
map("n", "<C-f>", "<cmd>Telescope find_files<CR>", { desc = "Find Files" })

-- 3. Ctrl + x: Close File (Safe Close)
map("n", "<C-x>", function()
  require("nvchad.tabufline").close_buffer()
end, { desc = "Close Buffer" })

-- 4. Ctrl + s: Save File (The VS Code way)
map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>", { desc = "Save File" })
-- Move Lines Up/Down (VS Code Style)
-- Normal Mode (Single Line)
map("n", "<A-j>", ":m .+1<CR>==", { desc = "Move Line Down" })
map("n", "<A-k>", ":m .-2<CR>==", { desc = "Move Line Up" })

-- Visual Mode (Multiple Lines)
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move Selection Down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move Selection Up" })
