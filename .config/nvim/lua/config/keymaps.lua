vim.keymap.set("n", "<leader>w", ":update<CR>", { desc="Save file" })
vim.keymap.set("n", "<leader>q", ":bd<CR>", { desc="Close buffer" })
vim.keymap.set("n", "<leader>Q", ":quitall<CR>", { desc="Quit neovim" })

-- buffer management
vim.keymap.set("n", "<leader>bv", ":vsplit<CR>")
vim.keymap.set("n", "<leader>bx", ":split<CR>")
vim.keymap.set("n", "<M-n>", ":bprev<CR>")
vim.keymap.set("n", "<M-i>", ":bnext<CR>")

-- view errors
vim.keymap.set("n", "<leader>p", "<cmd>lua vim.diagnostic.open_float()<CR>", { desc="Show diagnostic under cursor" })

 
-- vim.keymap.set({ "x" }, "<leader>S", "<cmd>'<,'>sort<cr><esc>", { desc="Sort selection" })

-- ctrl backspace (kill word)
vim.keymap.set("i", "<c-bs>", "<C-W>", { noremap = true, silent = true })
