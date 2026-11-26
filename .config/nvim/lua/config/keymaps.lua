vim.keymap.set("n", "<leader>w", ":write<CR>")
vim.keymap.set("n", "<leader>q", ":bd<CR>")
vim.keymap.set("n", "<leader>Q", ":quitall<CR>")

-- buffer management
-- vim.keymap.set("n", "<leader>bd", ":bd<CR>")
vim.keymap.set("n", "<leader>bv", ":vsplit<CR>")
vim.keymap.set("n", "<leader>bx", ":split<CR>")
vim.keymap.set("n", "<M-n>", ":bprev<CR>")
vim.keymap.set("n", "<M-i>", ":bnext<CR>")

-- view errors
vim.keymap.set("n", "<leader>p", "<cmd>lua vim.diagnostic.open_float()<CR>")

--[[ surround word with character
vim.keymap.set("n", "<leader>s", function()
	local char = vim.fn.getcharstr()
	if char == "\27" then return end

	vim.notify("you pressed " .. char)
end)
]]
