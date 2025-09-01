-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.api.nvim_set_keymap("n", "<leader>1", ":ToggleTerm 1<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>2", ":ToggleTerm 2<CR>", { noremap = true, silent = true })

vim.api.nvim_set_keymap("t", "<leader>1", "<C-\\><C-n>:ToggleTerm1<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("t", "<leader>2", "<C-\\><C-n>:ToggleTerm2<CR>", { noremap = true, silent = true })
