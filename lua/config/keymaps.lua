-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local keymap = vim.keymap.set

-- Disable default LazyVim neo-tree keymaps
keymap("n", "<leader>fe", "<cmd>Oil<cr>", { desc = "Explorer Oil (root dir)" })
keymap("n", "<leader>fE", "<cmd>Oil .<cr>", { desc = "Explorer Oil (cwd)" })
keymap("n", "<leader>e", "<cmd>Oil<cr>", { desc = "Explorer Oil (root dir)" })
keymap("n", "<leader>E", "<cmd>Oil .<cr>", { desc = "Explorer Oil (cwd)" })

-- Oil-specific keybindings
keymap("n", "-", "<cmd>Oil<cr>", { desc = "Open parent directory" })

-- Optional: Add more oil-specific keymaps
keymap("n", "<leader>-", "<cmd>Oil --float<cr>", { desc = "Open file explorer (floating)" })

vim.keymap.set("", "<ScrollWheelUp>", "<Nop>", { silent = true })
vim.keymap.set("", "<ScrollWheelDown>", "<Nop>", { silent = true })
vim.keymap.set("", "<ScrollWheelLeft>", "<Nop>", { silent = true })
vim.keymap.set("", "<ScrollWheelRight>", "<Nop>", { silent = true })
