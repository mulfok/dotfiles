require("obsidian").setup {
	legacy_commands = false, -- this will be removed in 4.0.0
	workspaces = {
		{
			name = "naga",
			path = "/win/Documents/Naga",
		},
	},
	picker = {
		name = "fzf-lua",
	},
}

vim.keymap.set("n", "<leader>os", "<cmd>Obsidian search<CR>")
vim.keymap.set("n", "<leader>of", "<cmd>Obsidian quick_switch<CR>")
vim.keymap.set("n", "<leader>oo", "<cmd>Obsidian open<CR>")
