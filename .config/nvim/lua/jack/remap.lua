vim.g.mapleader = " "

-- move selected lines up/down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- move between splits (replaces vim-tmux-navigator; Rex handles pane navigation)
vim.keymap.set("n", "<M-h>", "<C-w>h", { desc = "Window left" })
vim.keymap.set("n", "<M-j>", "<C-w>j", { desc = "Window down" })
vim.keymap.set("n", "<M-k>", "<C-w>k", { desc = "Window up" })
vim.keymap.set("n", "<M-l>", "<C-w>l", { desc = "Window right" })
