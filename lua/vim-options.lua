vim.g.mapleader = " "
vim.keymap.set("v", "<leader>y", '"+y', { desc = "Yank to clipboard" })
vim.keymap.set('n', '<leader>kk', vim.diagnostic.open_float, { silent = true })

-- windows
-- navigate
vim.keymap.set("n", "<leader>sh", "<C-w>h", {})
vim.keymap.set("n", "<leader>sj", "<C-w>j", {})
vim.keymap.set("n", "<leader>sk", "<C-w>k", {})
vim.keymap.set("n", "<leader>sl", "<C-w>l", {})
-- split
vim.keymap.set("n", "<leader>wj", ":sp<CR>", { silent = true })
vim.keymap.set("n", "<leader>wl", ":vsp<CR>", { silent = true })
-- resize
vim.keymap.set("n", "<leader>+", ":resize +5<CR>", { silent = true })
vim.keymap.set("n", "<leader>-", ":resize -5<CR>", { silent = true })
vim.keymap.set("n", "<leader>>", ":vertical resize +5<CR>", { silent = true })
vim.keymap.set("n", "<leader><", ":vertical resize -5<CR>", { silent = true })

-- text
vim.keymap.set("n", "<leader>j", ":m .+1<CR>==", { silent = true })
vim.keymap.set("n", "<leader>k", ":m .-2<CR>==", { silent = true })
vim.keymap.set("v", "<leader>k", ":m .-2<CR>==", { silent = true })
vim.keymap.set("v", "<leader>j", ":m .+1<CR>==", { silent = true })

-- buffers
vim.keymap.set("n", "<leader>l", ":bn<CR>", {})
vim.keymap.set("n", "<leader>h", ":bp<CR>", {})
vim.keymap.set("n", "<leader>x", ":bwipeout<CR>", {})

vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set shiftwidth=2")
vim.cmd("set softtabstop=2")
vim.cmd("set relativenumber")
