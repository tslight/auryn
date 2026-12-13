vim.cmd.colorscheme("quiet")

vim.g.mapleader = " "
vim.keymap.set("n", "<leader>w", ':wall<cr>', { desc = "Write" })
vim.keymap.set("n", "<leader>q", ':q!<cr>',   { desc = "Quit" })
vim.keymap.set("n", "<leader>e", ':e ', { desc = "Edit" })
vim.keymap.set("n", "<leader>b", ':b ', { desc = "Buffers" })
vim.keymap.set("n", "<leader>n", ':bn<cr>', { desc = "Buffer Next" })
vim.keymap.set("n", "<leader>p", ':bp<cr>', { desc = "Buffer Prev" })
vim.keymap.set("n", "<leader>d", ':bd<cr>', { desc = "Buffer Delete" })
vim.keymap.set("n", "<leader>t", ':terminal<cr>', { desc = "Terminal" })

vim.opt.clipboard = 'unnamedplus'
vim.opt.cursorline = true
vim.opt.laststatus=0
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.undofile = true
vim.opt.wrap = false
