local fzf = require('fzf-lua')

fzf.setup {
	winopts = {
		border = "none",
		preview = {
			border = "border-top",
		},
	},
	defaults = {
		git_icons = false,
		file_icons = false,
	},
}

vim.keymap.set("n", "<leader>ff", fzf.files,     { desc = "Search files" })
vim.keymap.set("n", "<leader>fg", fzf.live_grep, { desc = "Search text" })
vim.keymap.set("n", "<leader>fb", fzf.buffers,   { desc = "Search buffers" })
